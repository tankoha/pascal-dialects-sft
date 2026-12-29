# T31 External Design: Programs That Read Standard Input

## Purpose

The data sets have no program that reads its data with `ReadLn`: spec-v1 to
spec-v5 forbid it, and the verifier gives a program no input, so one that
reads runs into the time limit. User decision (2026-12-28): the data shall
teach `ReadLn(N)`. The approved proposal, with the facts checked for it, is
`docs/drafts/readln-input_jp.md`; this document is what was built.

## Behaviour

### `qlora_verify`

- When a source `<name>.pas` has a file `<name>.stdin` next to it (as
  `<name>.expected`), its text is the standard input of the program,
  followed by the end of the input. An empty file is an empty input.
- Every run of a repeated program (T30) and the run with `--leak-check` get
  the same text from its start. Compilers never get it.
- A program that does not read all of it, or closes its input, is judged by
  its output and exit code as usual.
- No `<name>.stdin`: as before T31, to the byte. No new option, outcome or
  result column.

### `qlora_dataset`

- A raw record may have the string field `stdin`; it is written as
  `main.stdin` before the verification and stays in the output record.
- Present but not a string: reject reason `schema: stdin`. Absent: as before.

### Generator (`gen/gen.bb`, `data-spec/` spec-v6)

- Topic `input`, the only one that reads standard input. Its replies have a
  fifth section `### stdin`, the record gets the field `stdin`. At most 20
  lines and 4096 characters.
- The job line of this topic says which way to read. Over the jobs: 40 %
  single values, 20 % a count and then the values, 10 % numbers to the end
  (`SeekEof`), 10 % lines to the end (`Eof`), 20 % checked input (half with
  `IOResult`, half with `TryStrToInt`). It also gives a theme (since pilot 1,
  where 12 of 20 programs counted even numbers or summed squares).
- Outcome `no-input`, with its own repair request: no `stdin` section
  (`no stdin section`), too much of it (`stdin too long`), a program that
  does not read (`the program does not read`), one that reads numbers with
  `while not Eof do Read(N)` (`Eof with Read`: it reads an extra 0), or, for a
  checked job, an input without a wrong value (`no wrong value`) or a
  program without `IOResult` where the job asks for it (`no IOResult`).
- The repair requests for `wrong-output`, `run-error` and `timeout` show the
  input. A `timeout` of a program that reads in another topic says that
  standard input is not available.
- Jobs of the other topics are asked as before.

## Unchanged

- `qlora_eval`: no input (a later step, if wanted). Published data sets.

## Acceptance

ITa T31 (`tests/ita/cases/T31-ita.cases.md`); the UT gate; `tests/gen/run.sh`.
A pilot of 20 fpc-delphi jobs: 10 or more accepted, then the other dialects.
