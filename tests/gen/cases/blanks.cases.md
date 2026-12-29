# Cases — output that differs only in blanks (`gen/gen.bb`)

Added 2026-12-29, before the code. In the main runs 166 `wrong-output` jobs
(Unleashed 36, Oxygene 28, objfpc 51, fpc-delphi 51) ended with a program
whose output differs from `expected_stdout` only in blanks at line ends or in
the final line breaks. The repair message showed the output, but such a
difference cannot be seen in it. The user chose to tell the generator and
let it repair ("やり直させる"). Run: `bash tests/gen/run.sh` (no network: a fake
Ollama and a fake verifier).

Rule 1 (message): when output and `expected_stdout` are equal after removing
blanks (space, tab, carriage return) at line ends and empty lines at the end, the repair
message says so, quotes the first line that differs on both sides, and says
which side to change: a blank in the output, the program; a blank only in
`expected_stdout`, that section; else the final line breaks, the program.
Any other `wrong-output` keeps its message.

Rule 2 (`redo-blanks OUT NEW`): writes `NEW/jobs.edn` and `NEW/redo.edn` from
the jobs of `OUT` that ended this way; `OUT` is not changed, an existing `NEW`
is refused. `run NEW VERIFY` then goes on from each job's last reply with the
message of rule 1 (at most four more requests);
`generator.repair_attempts` counts on from the earlier ones.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-BLANK-001 | Blank printed by the program | run (CLI) | the program prints `3 `, `expected_stdout` has `3`; then a good reply | second request says `only in blanks`, quotes `"3 "` and `"3"`, says `Change the program`; the job is accepted | |
| GEN-BLANK-002 | Blank in `expected_stdout` | run (CLI) | the program prints `3`, `expected_stdout` has `3 ` | the message says `Correct expected_stdout`, not `Change the program` | |
| GEN-BLANK-003 | No final line break | run (CLI) | the program prints `3\n2\n1` without the last line break | the message says `final line break` and `Change the program` | `expected_stdout` always ends with one |
| GEN-BLANK-004 | A real difference | run (CLI) | the program prints `4`, and in another run `3 ` and a wrong line 2 | the old message (`Decide which is wrong`), no `only in blanks` | |
| GEN-BLANK-009 | Carriage returns | run (CLI) | the program prints `3\r\n2\r\n1\r\n` | the message says `only in blanks`, `carriage return` and `Change the program` | 4 of the 51 fpc-delphi jobs |
| GEN-BLANK-005 | `redo-blanks` selects | redo-blanks (CLI) | a run with an accepted job, a blank-only one, a real wrong-output, a compile-error | `NEW/jobs.edn` holds only the blank-only job, unchanged; `OUT` byte for byte as before; exit 0, the count printed | the last log line of the job counts |
| GEN-BLANK-006 | `run` goes on from the last reply | run (CLI) | the `NEW` of 005, a good reply | the only request ends with the old reply (assistant) and the message of rule 1 (user); accepted; `repair_attempts` 4; the record's `job` is the job of `OUT` | three repairs before |
| GEN-BLANK-007 | Refusals | redo-blanks (CLI) | an existing `NEW`; no `NEW`; `OUT` without such a job | exit 2, 2, 2; nothing written | |
| GEN-BLANK-008 | A second run | run (CLI) | `run NEW` again after 006 | no request, raw.jsonl unchanged | a stopped redo can be continued |
