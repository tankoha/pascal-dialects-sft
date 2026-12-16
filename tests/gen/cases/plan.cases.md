# Cases — `plan-more` with chosen features and topics (`gen/gen.bb`)

Added 2026-12-15 in stage 0 (tch-fpc DESIGN 8.20): the pool lacked
`unleashed.match` (1 of 5) and the topics `games`, `text-report` (1 of 2),
and `plan-more` could only choose task types; features and topics followed
the job number. Written before the code. Run: `bash tests/gen/run.sh`
(Babashka, `clojure.test`, no network, no call).

Usage: `bb gen/gen.bb plan-more COUNTS OUT SEED [TYPES [FEATURES [TOPICS]]]`;
`-` (or the argument left out) keeps the default of that argument.
FEATURES: feature ids of the dialect (`data-spec/dialects.md`), comma-separated;
the i-th new job of a dialect gets FEATURES[i mod n] as its first feature, the
second as before (`fs[(k+5) mod n]`, dropped when equal). TOPICS: topics of
`data-spec/topics.md`; the i-th new job gets TOPICS[i mod n]. Names compared
literally.

Fixture: OUT = a temporary directory under `work/` with `jobs.edn` of two
Unleashed jobs (`unleashed-00001`, `unleashed-00002`); `GEN_FAMILY=mistral`.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-PLAN-001 | Default unchanged | plan-more | `plan-more unleashed=6 OUT 7`, and the same with `- - -` | the two files byte-identical; 8 jobs, new ids `unleashed-00003`…`00008` | regression: no argument = `-` |
| GEN-PLAN-002 | Chosen feature first | plan-more | `plan-more unleashed=4 OUT 7 - unleashed.match` | each new job's `features` starts with `unleashed.match`; 1 or 2 features, distinct; task types the default mix of k (00003: write) | |
| GEN-PLAN-003 | Features and topics in turn | plan-more | `plan-more unleashed=4 OUT 7 write unleashed.match,unleashed.generic games,text-report` | first features match, generic, match, generic; topics games, text-report, games, text-report; all write | |
| GEN-PLAN-004 | Unknown feature or topic | plan-more | FEATURES `unleashed.Match`; `objfpc.class`; `match`; TOPICS `Games`; `cooking` | each: non-zero exit, stderr `unknown feature` / `unknown topic`; `jobs.edn` unchanged | upper case and a bare name refused (literal) |
| GEN-PLAN-005 | Relative and absolute OUT | plan-more | OUT given relative to cwd (cwd its parent) and absolute | both append (2 → 6 jobs) | |

## New jobs first (`GEN_PLAN_FIRST`, stage 2, 2026-12-16)

`plan-more` appends; `run` hands out the jobs not yet in `raw.jsonl` in the
order of `jobs.edn`, so in stage 2 jobs added for the weak topics
`text-report` and `records` would come after about 3 400 others, when the
task-type quotas are nearly full, and would mostly be passed over. The user
chose a way to put them first ("先頭に入れる機能"). Written before the code.

Rule: with `GEN_PLAN_FIRST=1` `plan-more` writes the new jobs before the old
ones (the old ones keep their order; ids, topics, features and language are
those it would append). Unset, empty or `0`: appended, as before. Any other
value: exit 2, stderr names `GEN_PLAN_FIRST`, `jobs.edn` unchanged. A `run`
started afterwards hands out the new jobs first (done jobs stay skipped).

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-PLAN-006 | New jobs first | plan-more | `GEN_PLAN_FIRST=1 plan-more unleashed=4 OUT 7 - - text-report,records`; the same without the variable on another OUT | 6 jobs; ids `00003`…`00006`, then `00001`, `00002`; the 4 new jobs equal those appended without the variable | |
| GEN-PLAN-007 | Unset, empty, 0 | plan-more | `GEN_PLAN_FIRST` unset, `""`, `0`, each `plan-more unleashed=2 OUT 7` | the three files byte-identical; new jobs last | default |
| GEN-PLAN-008 | Bad value | plan-more | `GEN_PLAN_FIRST` = `yes`, `true`, `2` | each: exit 2, stderr contains `GEN_PLAN_FIRST`; `jobs.edn` unchanged | compared literally |
| GEN-PLAN-009 | run takes them first | run (CLI) | OUT with jobs 00001 (already in raw.jsonl) and 00002; `GEN_PLAN_FIRST=1 plan-more unleashed=1 OUT 7`; `run OUT VERIFY 1` with a fake Ollama and verifier | raw.jsonl gains `unleashed-00003` only | one job (MAX 1) |
