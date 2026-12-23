# Cases — a model abort in `gen/gen.bb`

Added 2026-12-16 at the start of stage 2. On job `unleashed-00004` (attempt
unknown: the failed call left no log line) Ollama answered
`HTTP 500 {"error":"prediction aborted, token repeat limit reached"}`:
devstral repeated itself and Ollama cut the reply off. gen.bb treated it
like every Ollama failure (an expired session, the server down) and stopped
the run after 3 of 3 000 jobs (exit 4). The user chose to drop such a job and
go on ("直して再開"). Written before the code. Run: `bash tests/gen/run.sh`
(Babashka, `clojure.test`, no network: a fake Ollama on 127.0.0.1 and a fake
verifier).

Rule: an Ollama reply with HTTP 500 whose body contains
`token repeat limit reached` is the outcome `model-abort` of that attempt
(detail: the body). The job ends there, with no repair (there is no answer
to repair): `log.jsonl` gets the attempt's line, `raw.jsonl` the final line
(`verify` `model-abort`, the job), and the run goes on with the next job.
Every other Ollama failure (another status or body, no connection) still
stops the hand-out of new jobs and ends the run with exit 4.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-ABORT-001 | Abort on the first attempt | run (CLI) | two jobs; the fake Ollama answers the first call with HTTP 500 `{"error":"prediction aborted, token repeat limit reached"}`, then a good reply | exit 0; raw.jsonl: job 1 `verify` `model-abort`, job 2 `accepted`; log.jsonl: job 1 one line, outcome `model-abort`, detail contains `token repeat limit` | one worker, so the order is fixed |
| GEN-ABORT-002 | Abort on a repair | run (CLI) | one job; replies: a program the fake verifier rejects, then the HTTP 500 abort | exit 0; raw.jsonl one line, `verify` `model-abort`; log.jsonl two lines: `compile-error`, `model-abort`; no `-fix` record | the attempt before the abort is not lost from the log |
| GEN-ABORT-003 | Other Ollama failure still stops | run (CLI) | one job; the fake Ollama answers HTTP 500 `{"error":"model runner has unexpectedly stopped"}` | exit 4; stderr contains `stopped:` and `ollama failed: HTTP 500`; raw.jsonl has no line for the job (a rerun does it again) | unchanged behaviour |

## Many aborts in a row (2026-12-24)

Added after the Oxygene run: from 2026-12-22 04:22 Ollama answered every
request with the reply above, and the run used up 762 jobs in 75 minutes
(HANDOFF 8). Outside that failure `runs/stage2` and `runs/oxy-stage2` have no
model abort at all. Written before the code.

Rule: when `GEN_ABORT_MAX` jobs in a row (default 5; the order in which jobs
end, over all workers) end `model-abort`, the model is taken as broken: no
new job is handed out, the jobs in progress finish, exit 4, and stderr says
so. The jobs of that row are not written to `raw.jsonl`, so a rerun does
them again; their attempts stay in `log.jsonl`. A shorter row is written as
before, once a job ends otherwise or the run ends. `GEN_ABORT_MAX=0`: never
stop. Anything but a whole number is refused before the first call (exit 2).

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-ABORT-004 | A row of aborts stops the run | run (CLI) | 8 jobs, every reply the abort, `GEN_ABORT_MAX` not set | exit 4; stderr contains `stopped:`, `5 jobs in a row` and `model-abort`; raw.jsonl empty; log.jsonl 5 lines; 5 calls | default 5 |
| GEN-ABORT-005 | A rerun does the jobs again | run (CLI) | the OUT of 004 again, every reply good | exit 0; the 8 jobs once each in raw.jsonl, all `accepted` | nothing lost |
| GEN-ABORT-006 | A good job ends the row | run (CLI) | 9 jobs: 4 aborts, 1 good, 4 aborts | exit 0; raw.jsonl 9 lines in the order of the jobs, 8 `model-abort`, the fifth `accepted` | 4 is below the limit, also at the end of the run |
| GEN-ABORT-007 | Limit from the environment | run (CLI) | 4 jobs, every reply the abort, `GEN_ABORT_MAX=2` | exit 4; stderr contains `2 jobs in a row`; raw.jsonl empty; 2 calls | |
| GEN-ABORT-008 | Limit off | run (CLI) | 7 jobs, every reply the abort, `GEN_ABORT_MAX=0` | exit 0; raw.jsonl 7 lines, all `model-abort` | the behaviour before |
| GEN-ABORT-009 | Bad limit | run (CLI) | `GEN_ABORT_MAX` = `x`, `-1`, `1.5` | exit 2; stderr contains `GEN_ABORT_MAX`; no call, no raw.jsonl | |
| GEN-ABORT-010 | Another failure after a short row | run (CLI) | 4 jobs: 2 aborts, then HTTP 500 `model runner has unexpectedly stopped` | exit 4; stderr contains `ollama failed: HTTP 500`; raw.jsonl has the 2 aborts only | |
| GEN-ABORT-011 | Several workers | run (CLI) | 12 jobs, every reply the abort, 3 workers | exit 4; stderr contains `5 jobs in a row`; raw.jsonl empty; at most 7 calls | the 2 jobs in progress when the run stops are not written either |
| GEN-ABORT-012 | Empty limit is the default | run (CLI) | 8 jobs, every reply the abort, `GEN_ABORT_MAX` empty | exit 4; 5 calls | |
