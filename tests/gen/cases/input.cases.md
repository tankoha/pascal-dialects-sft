# Cases — programs that read standard input (`gen/gen.bb`, `gen/input.bb`)

T31, 2026-12-29 (design: `docs/external-design/T31-external.md`). Run: `bash
tests/gen/run.sh` (no network: a fake Ollama and a fake verifier that runs
the "program", a shell line, with `main.stdin` when it is there).

| Case ID | Title | Function | Input | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-INPUT-001 | A reply with stdin | run | topic `input`, stdin `21`, a program that reads it | accepted; record field `stdin` = `21\n`; the verifier found `main.stdin` with that text; the job message asks for five sections | |
| GEN-INPUT-002 | No stdin section, or an empty one | run | the reply without the section, then with an empty fence, then a good one | outcomes `no-input` (detail `no stdin section`) twice, `accepted`; the repair request names `### stdin`; the verifier did not run for them | |
| GEN-INPUT-003 | The program does not read | run | stdin given, a program without a read | `no-input`, `the program does not read`; the repair request says so | |
| GEN-INPUT-004 | What counts as reading | reads-input? | yes: `ReadLn(N)`, `readln;`, `READ (X)`, `System.ReadLn(S)`, `var s := readLn();`, `Console.ReadLine()`; no: in a string, in each kind of comment, `property A: Integer read FA`, `function Read(X)`, `Reader.ReadLine`, `MyReadLn(1)`, none | as listed | |
| GEN-INPUT-005 | Wrong output | run | the program prints other output for the input | the repair request shows the input and the output made with that input | |
| GEN-INPUT-006 | Time limit | repair request | `timeout` with stdin; without, program reads; without, does not read | shows the input and asks about the loop; says standard input is not available; the message as before T31 | |
| GEN-INPUT-007 | Another topic | run | topic `games`, a reply with `### stdin` | accepted; no field `stdin`, no `main.stdin`; the job message is the job line only, as before T31 | |
| GEN-INPUT-008 | Limits | run / stdin-problem | 20 and 21 lines; 4096 and 4097 characters | nil and `stdin too long` | |
| GEN-INPUT-009 | Fix record | run | first reply does not compile, the second is accepted | both records have `stdin` | |
| GEN-INPUT-010 | Reply text | reply-text, reply-answer | a record with and without `stdin` | section `### stdin` between answer and expected_stdout; none; the answer ends before `### stdin` | copy gate |
| GEN-INPUT-011 | Ways to read | input-kind | the job numbers 1..200 | 40 % plain, 20 % count, 10 % seekeof, 10 % lines, 10 % ioresult, 10 % trystr (before pilot 1: 20 % checked); every task type gets at least four kinds; nil for `example-01` | |
| GEN-INPUT-012 | No sections | run | a reply without sections | the request names five sections | |

Added after pilot 1 (2026-12-29: 16 of 20 accepted, but 12 of 20 counted even
numbers or summed squares, none used `IOResult`, one checked job had no wrong
value, and one accepted program read an extra 0 with `while not Eof do Read(N)`):

| Case ID | Title | Function | Input | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-INPUT-013 | A theme for every job | input-theme, input-job-text | the job numbers 1..60 | the job message names the theme; no theme more than 4 times; `lines` jobs get a text theme; none for `example-01` | |
| GEN-INPUT-014 | `Eof` with `Read` of numbers | stdin-problem | `while not Eof do Read(N)`, `not eof(input)`, with `begin`; ok: `SeekEof`, `ReadLn`, a `Char` variable, `Eoln` | `Eof with Read`; nil | |
| GEN-INPUT-015 | A checked job | run / stdin-problem | jobs of the kinds ioresult and trystr: stdin of numbers only; with `abc`; ioresult without `IOResult` in the program; Oxygene | `no wrong value`; nil; `no IOResult`; nil for Oxygene | the wrong value: a line that is not only numbers |
| GEN-INPUT-017 | Two reading rules (pilot 2) | input-job-text, no-input-text, spec.md | jobs of the kinds plain, seekeof, ioresult; Oxygene | plain: `ReadLn(N)` drops the rest of its line; seekeof: `Read(N)`; ioresult and its repair request: `Code := IOResult` once; not in the Oxygene texts; both rules in the specification | |
| GEN-INPUT-016 | Their repair requests | no-input-text | each detail | names `SeekEof`; asks for a wrong value; names `{$I-}` | |
