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
