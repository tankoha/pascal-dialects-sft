# T30 External Design: Repeated Runs of Concurrent Programs

## Purpose

The filter (`qlora_verify`, unit `DialectVerify`) runs a program once and
compares its output with the expected file. A program with a race (threads
that write shared variables, results printed in completion order) can print
the expected output on that one run and a different one on the next.

Measured (2026-12-15, tch-fpc DESIGN 8.21): rebuilding v1.2 rejected
`unleashed-00345` once as `wrong-output`; alone it was accepted. Its
program pushes 0..9 from `for parallel` onto a locked stack and prints in
pop order. All 185 `unleashed.parallel` and 198 `unleashed.async` records
of v1.2, built as the filter builds them and run 1000 times each with the
output through a pipe: 12 records (11 in train, `unleashed-01203-fix` in valid) printed something other
than `expected_stdout` 3 to 69 times. The data specification already asks
for a fixed output order; one run cannot see that a program breaks it.

User decision (2026-12-15, tch-fpc DESIGN 8.18 T30): run a concurrent
program up to N times, default 100; a differing run rejects it.

## Behaviour

**Concurrent program.** A program is concurrent when its source text has
one of the markers `for parallel`, `async`, `await`, `lock(`, `TThread`,
`BeginThread`, compared without regard to case. Between `for` and
`parallel` any white space counts (blanks, tabs, line ends); `lock (` with
a blank counts as `lock(`. A marker in a comment or a string counts too: a
false hit only costs runs, a miss lets a race through. The markers are
looked for in the source, not in the record's `features` label, which the
generator writes and may leave out.

- `qlora_verify`: the source is the file given (or found in a directory).
- `qlora_dataset`: the source is every block of the record (the program and
  its units).

**Repeated runs.** When a concurrent program's first run is `accepted`
(with `--leak-check`: also after the leak verdict), it runs again, up to
N − 1 more times, in the same work directory, with the same environment and
time limit. The first run that does not end with exit code 0 within the
time limit and print exactly the expected output ends the runs:

| Outcome | Detail | Good? |
|---|---|---|
| `flaky-output` | `k/N`: k the run that differed (2..N), N the repeat count | no |

All runs alike: the outcome stays `accepted`, detail `''`.

Any other first outcome (`wrong-output`, `run-error`, `timeout`,
`no-expected`, `leak`, `compile-error`, pitfall samples, `skipped`) is not
repeated and stays as before T30. A program that is not concurrent runs
once.

### `qlora_verify`

```
qlora_verify [--dialect D] [--timeout SECONDS] [--leak-check] [--repeat N] PATH...
```

- `--repeat N`: N an integer 1..1000; default 100. `--repeat 1` gives the
  result lines of the filter before T30. Given twice, the last counts.
- A missing, non-numeric, zero, negative or too large value, the option in
  capitals, or `--repeat=N`: the usage line, exit 2. After `--` the word is
  a path.
- Exit codes unchanged: 0 all good, 1 some not (a `flaky-output` line
  makes it 1), 2 usage.

### `qlora_dataset`

- `--repeat N`: 1..1000, default 100. A bad value: `--repeat: an integer in
  1..1000, got "<V>"`; a missing one: `--repeat: value missing` (exit 2 with
  the usage line, as the other options).
- A record whose verification gives `flaky-output` is rejected with reason
  `verify: flaky-output` and detail `k/N` in `rejects.jsonl`; the card
  counts it under `verify`.

### Callers

| Caller | Effect |
|---|---|
| `qlora_dataset` (T19) | `--repeat N`, default 100 |
| `qlora_verify` CLI, `gen/gen.bb` | default 100; `gen.bb` passes no `--repeat`, so a generated concurrent program runs up to 100 times; a `flaky-output` gets gen.bb's general repair message (`The reply was not accepted (flaky-output k/N) …`) |
| `qlora_eval` (T20) | unchanged: one run (an evaluation judges the model's answer as it is, the same way as before T30, so numbers stay comparable) |

### Cost

About 7 ms a run through a pipe (2026-12-15): N = 100 adds about
4.5 minutes for a v1.2-sized build (383 concurrent records). A program
that runs close to the time limit can take up to N times that limit.

Chance to see a fault that shows in a fraction p of runs: 1 − (1 − p)^(N−1)
(the first run was right). N = 100: p = 4 % about 98 %, p = 1 % about 63 %,
p = 0.3 % about 26 %.

## Unchanged

- Result line format, the other outcomes, details and exit codes; with
  `--repeat 1`, or for a program without markers, byte-identical result
  lines.
- The build, the work directories and their removal; Oxygene programs run
  in the flatpak as before (repeated the same way when concurrent).
- `qlora_eval`; v1–v1.2 (not rebuilt: T30 applies from spec-v5).

## Out of Scope

- A static check of shared writes in `for parallel` bodies (rawpaco; a
  possible addition with T27).
- A dedicated repair message in `gen/gen.bb` for `flaky-output` (prompt
  text, the user's).
- The data specification's `verify: flaky-output` entry (spec-v5, a later
  step).

## Acceptance

The ITa of T30 (`tests/ita/cases/T30-ita.cases.md`, `tests/ita/T30-run.sh`):
planted programs — a concurrent program that changes its output on its
second run (a counter file in its work directory) gives `flaky-output`; a
stable concurrent program stays `accepted`; a program without markers runs
once; with `--repeat 1` the result lines equal those of the filter before
T30; `qlora_dataset` rejects the planted record with `verify:
flaky-output`. The 12 records of v1.2 are run with the default and the
count reported (not an oracle: the races are not deterministic). The UT
gate passes.
