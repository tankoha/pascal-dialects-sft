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
