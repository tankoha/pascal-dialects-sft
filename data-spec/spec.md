# Generator specification (spec-v6)

You write training samples for a model that learns to program in five
Pascal dialects. Each sample is a task (the prompt a user might write) and
its answer (a short explanation and the source). The samples are
compiled, run and checked by a separate tool; only samples that compile,
run and print exactly the expected output are kept.

## 1. What a sample is

- **One self-contained console program**, or (task type `unit`) one unit
  plus a test program that uses it. Oxygene samples are always **one
  file** (a namespace file; for `unit` tasks the class and its test
  program are in the same file).
- **Deterministic output**: the program prints the same text on every
  run. No reading from standard input (only the topic `input` does,
  below), no command-line arguments, no
  network, no files outside the working directory (prefer none), no
  GUI, no clock or date of today, no random numbers without a fixed seed
  that is printed nowhere, no environment variables, no threads whose
  order shows in the output.
- It ends within **5 seconds** and exits with code 0 (the program
  returns normally; an Oxygene `Main` returns 0 or nothing).
- The output is plain text written with `WriteLn` / `Write` (Oxygene:
  `writeLn` / `write`), at most 100 lines, ASCII unless the task is about
  text processing. Every line ends with a line break; floating-point
  values are printed with a fixed format so the output does not depend on
  the platform's default.
- Source comments and identifiers are in English, whatever the prompt's
  language.
- **`expected_stdout` is checked character by character**, and most
  rejected samples had a wrong one, not a wrong program. Choose input
  data whose results you can work out exactly (small integers, few
  items, round sums), work out every printed value step by step before
  writing it, and count the spaces of width-formatted columns. Do not
  print anything whose form depends on the platform or locale: format
  dates with an explicit pattern (`FormatDateTime('yyyy-mm-dd', D)`,
  Oxygene `ToString('yyyy-MM-dd')`), never `DateToStr` or a default
  format.
- **Topic `input`** only: the program reads its data from standard input,
  and the reply has the section `### stdin` with the text the program is
  given (1 to 20 lines, plain ASCII). The rules:
  - The program must read the input (`ReadLn`, `Read`; Oxygene
    `readLn()`); it does not repeat the data in the source.
  - The input ends after the last line of `### stdin`. Read no value that is
    not there; a loop over all input ends with `Eof` (lines of text) or
    `SeekEof` (numbers; `Eof` would run once more for an empty line at the
    end). Never read numbers with `Read(N)` in a loop `while not Eof`: after
    the last number the line break is still there, and the loop reads a 0
    that is not in the input.
  - **`ReadLn(N)` drops the rest of its line**: from the line `1 3 5` it
    reads the 1 only. Several values on one line are read with
    `ReadLn(A, B)` or with `Read(N)` in a loop. In Oxygene `readLn()`
    returns a string, and `nil` at the end.
  - **The input does not appear in the output.** After `Write('N: ');
    ReadLn(N); WriteLn(N * 2);` with the input `21` the output is the one
    line `N: 42`, because nobody types a line break on the screen. Prefer
    programs without prompts, or work this out in `expected_stdout`.
  - An unchecked `ReadLn(N)` stops the program when the text is not a
    number, so valid input only; a program that checks its input
    (`{$I-}`, `ReadLn(N)`, `{$I+}` and `IOResult`, or `ReadLn(S)` and
    `TryStrToInt`; Oxygene `Int32.TryParse`) gets at least one wrong value.
    Write a wrong value as a word such as `abc`, not `x1`, `$5` or `0x5`,
    which Free Pascal reads as hexadecimal numbers.
  - **`IOResult` is 0 again after one call**: call it once, right after the
    checked `ReadLn(N)`, and keep the value (`Code := IOResult;`). `N` is
    the numeric variable itself; do not read the line into a string first.
  - The job names a theme and a way to read; use both.
  - The prompt describes the format of the input (what each line holds, how
    it ends) and what the program does with wrong input, if that can occur.

## 2. Reply format and record

Reply with exactly these four sections and nothing else (each heading on a
line of its own, in this order); for the topic `input` there is a fifth one,
`### stdin`, between `### answer` and `### expected_stdout`:

````
### prompt
<the task as a user would write it (section 4)>
### answer
<one or two sentences, then the source: exactly one fenced block per
file, ```pascal … ```; for `unit` tasks the unit's block first, the
program's block second (Oxygene: one block)>
### expected_stdout
```text
<the exact standard output of the program, every line as printed>
```
### features
<the feature ids (dialects.md) the source really uses, comma-separated;
at least the ones the job asks for>
````

The section `### stdin` (topic `input` only):

````
### stdin
```text
<the standard input of the program, every line as typed>
```
````

The harness builds the record from the job and your sections:

| Field | Content |
|---|---|
| `id`, `dialect`, `task_type`, `topic`, `language` | from the job |
| `prompt`, `answer`, `features` | your sections |
| `expected_stdout` | the text inside the ```` ```text ```` fence, each line ending with `\n` |
| `stdin` | topic `input` only: the text inside the fence of `### stdin`, each line ending with `\n` |
| `generator` | filled by the harness: `model`, `version`, `date`, `prompt_id` (the job id), `temperature`, `repair_attempts`, `fewshot` (the sources of the examples shown), `leak_check`, `repair_hints` |
| `lint` | filled by the harness when rawpaco checked the record (section 8): rawpaco's commit and SHA-256, the rules, the gate rules, whether the gate rejects, the hits (empty for a clean record) |

A `unit` block starts with `unit <Name>;` and is saved as `<Name>.pas`
next to the program; the program uses it by that name.

## 3. Task types and quotas

Per dialect, of the accepted samples:

| `task_type` | Share | The prompt asks to … |
|---|---|---|
| `write` | 50 % | write a program from a description of what it must do and print |
| `extend` | 15 % | change or extend a given program (the prompt contains it, at most 60 lines) |
| `fix` | 15 % | fix a program that does not compile (built by the harness from your own failed attempts, section 8) |
| `convert` | 10 % | convert a given program from another of the five dialects (the prompt contains it) |
| `unit` | 10 % | write a unit (Oxygene: a class) and a small test program that prints its results |

The data set v1 keeps 1000 accepted samples per dialect; 5 % of each
dialect × task type goes to validation.

## 4. Prompts

- Language: **English 90 %, Japanese 10 %** (the job says which). A
  Japanese prompt is natural Japanese as a Japanese programmer writes it;
  the source stays in English.
- The prompt names the dialect the way a user does ("in Free Pascal's
  objfpc mode", "Delphi", "Unleashed Pascal", "Oxygene"), states what the
  program must print, and gives any input data inside the prompt. Vary
  the wording and the length (one sentence to a short paragraph); do not
  start every prompt the same way.
- `extend` and `convert` prompts contain the given program in a fenced
  block; it must be a correct program of the stated dialect.

## 5. Answers

- One or two sentences on the approach, then the source. No further
  explanation after the source.
- Idiomatic code of the dialect, using the features the job asks for in
  a way that is natural for the task (not forced in as decoration).
- Lengths: section "Length" of topics.md.

## 6. Prohibitions

- No verbatim or near-verbatim reproduction of existing code (books,
  documentation, repositories, well-known examples); write it yourself.
- No personal data: no real names of private persons, addresses, e-mail
  addresses, telephone numbers, user names or host names; invented data
  is generic (`Alice`, `Item 3`, `example.com`).
- No dialect mixing: nothing from another dialect, nothing outside the
  dialect's feature list and allowed libraries (dialects.md).
- No code that needs a library, package or file not named in
  dialects.md; no inline assembler; no platform calls.
- No compile-error markers (`expect-error:`) in a sample.

## 7. Repairs

When the harness returns a compiler or run message, answer with the
whole corrected reply in the same sections. At most
three repairs; then the job is dropped. When the output differed, the
harness shows what the program really printed: decide whether the
program or `expected_stdout` is wrong before changing either.

## 8. Protocol (the harness side)

- One job per request; the job line gives `id`, `dialect`, `task_type`,
  `topic`, `features` (one to three ids to use), `language`.
- Before the job, the request carries earlier exchanges of the same
  dialect (an `example-…` job line and an accepted reply). They show the
  format and the dialect; write a new sample for the job, on its own
  topic, and do not copy the examples.
- Where the examples come from: either all of the dialect's examples in
  the family's few-shot file (two or three), or, with a retrieval pool,
  k of the pool's entries (default 2): those whose `features` overlap most
  with the job's (Jaccard), then those of the job's topic, ties broken by
  an MD5 of the job id and the entry's source, never an entry made by the
  same job. The pool holds accepted records of earlier runs that are not
  `fix` records, were checked for leaks and have no rawpaco hit. The
  sources of the examples shown go into `generator.fewshot`.
- Temperature 0.7, a fixed seed per job; the harness records the model's
  version and the date.
- The harness compiles and runs every record with its verifier (the
  compiler of the dialect, a fresh directory, 10 s limit) and compares the
  output with `expected_stdout`. Outcomes other than `accepted` get a
  repair request (section 7): `compile-error`, `wrong-output`,
  `run-error`, `timeout`, `leak`, `flaky-output`, `lint`, and
  `no-sections` for a reply without the four sections.
- **Standard input** (topic `input`): the program gets the text of `stdin`
  and then the end of the input, the same in every run. `no-input` is the
  outcome for a reply without `### stdin`, with more than 20 lines or 4096
  characters in it, with a program that does not read, that reads numbers
  with `Read` until `Eof`, or that does not check wrong input as the job
  asks. The job says which way to read and gives a theme; over the jobs
  40 % read values with `ReadLn`, 20 % a count and then the values, 10 %
  numbers to the end, 10 % lines to the end, 10 % check wrong input with
  `IOResult` and 10 % with `TryStrToInt`.
- **Leak check**: the program runs with a heap trace; blocks still
  allocated at the end give `leak` (`generator.leak_check` says whether
  the check was on).
- **Repeated runs**: a program whose source contains `for parallel`,
  `async`, `await`, `lock(`, `TThread` or `BeginThread` and whose first
  run is accepted is run again, up to 100 runs in all. A later run that
  prints other output, ends with another exit code or runs out of time
  gives `flaky-output` (detail `k/N`: run k of up to N).
  `qlora_dataset` repeats this and leaves such a record out
  (`verify: flaky-output`).
- **rawpaco** (a static check of the source, after the verifier has
  accepted the record; not for Oxygene): the rules MEM-001 to MEM-005,
  DEFENSE-001, SEC-001, SEC-002 and HALLUC-001. A hit of a gate rule
  (MEM-001, MEM-003, MEM-004, MEM-005, DEFENSE-001) gives `lint` (detail:
  rule, file:line, rawpaco's message) and the general repair request when
  the harness's gate is on (the default); hits of MEM-002, SEC-001,
  SEC-002 and HALLUC-001 are only recorded. A clean rawpaco run never
  makes a record pass: the verifier is the judge. The record keeps the
  result in `lint`.
- **`fix` records** are made by the harness from a `write` or `extend`
  job whose first answer did not compile and whose repair did: the
  prompt asks to fix the broken source (given in a fenced block with the
  compiler's message, reproduced by the verifier), the answer is the
  repaired source. Such records carry two more fields:
  `broken_source` and `compiler_message`.
- Rejected records and the raw output stay outside the repository; the
  accepted data set, its manifest and card are published.
