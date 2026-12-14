# Cases — rawpaco in `gen/gen.bb` (T27)

Design: tch-fpc `docs/DESIGN.md` 8.20 ("rawpaco as a second check",
"Decisions (user, 2026-12-13, later)", "Implementation tasks": T27). DESIGN
8.18's task table has no T27 row; this table is the acceptance oracle
(written before the code, 2026-12-15). Run: `bash tests/gen/run.sh`
(Babashka, `clojure.test`; no network: fake Ollama, fake verifier and a fake
rawpaco script; GEN-LINT-013 runs the real rawpaco when
`GEN_TEST_RAWPACO=<binary>` is set and is skipped otherwise). Pure functions
in `gen/lint.bb`.

What T27 does (8.20): after the verifier accepts a record, rawpaco runs on
the record's sources (`main.pas` and its units, as written for the
verifier): `rawpaco --format=json --fail-on=warning --only=<rules>`, rules
`RAWPACO-MEM-001`…`005`, `RAWPACO-DEFENSE-001`, `RAWPACO-SEC-001`/`002`,
`RAWPACO-HALLUC-001`. The gate (user, 2026-12-13): a hit of MEM-001, 003,
004, 005 or DEFENSE-001 gives the outcome `lint` and a repair request when
`GEN_RAWPACO_REJECT=1` (the default once `GEN_RAWPACO` is set); the other
rules are report-only. Every linted record stores `lint`: the rawpaco commit
and binary SHA-256, the rules, the gate, whether it rejects, and the hits
(an empty list for a clean record). Oxygene records are not linted (rawpaco
reads FPC Pascal; not measured on Oxygene). The repair request uses the
driver's general message with rawpaco's own messages in its detail (no new
prompt text: the user decides the wording, as for `flaky-output`).

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-LINT-001 | Parse rawpaco's output | parse-output | stdout = banner line + `[{ruleId, file "/x/y/main.pas", line 9, column 3, severity "error", message "m"}]`; `[]` after the banner; `[]` alone; `garbage`; banner only | one hit `{:rule "RAWPACO-DEFENSE-001" :file "main.pas" :line 9 :column 3 :severity "error" :message "m"}` (file reduced to its name); []; []; throws; throws | |
| GEN-LINT-002 | Gate and report-only rules | gate-hits | hits of all nine rules, and `rawpaco-mem-001` (lower case) | gate: MEM-001, MEM-003, MEM-004, MEM-005, DEFENSE-001 in input order; MEM-002, SEC-001, SEC-002, HALLUC-001 and the lower-case id not | ids compared literally |
| GEN-LINT-003 | Detail of a `lint` outcome | lint-detail | gate hits MEM-003 `main.pas` 6 `"L" … never freed`, DEFENSE-001 `Shapes.pas` 9 `except block is empty` | `RAWPACO-MEM-003 main.pas:6 "L" … never freed; RAWPACO-DEFENSE-001 Shapes.pas:9 except block is empty` | rule id and line, as `leak` |
| GEN-LINT-004 | No rawpaco without `GEN_RAWPACO` | gen.bb run | fake Ollama and verifier, `GEN_RAWPACO` unset, and set to the empty string | exit 0, record `accepted`, no `lint` key; the fake rawpaco never called | default when unset |
| GEN-LINT-005 | Clean record | gen.bb run | `GEN_RAWPACO=<fake>` printing `[]`; reply with a program and a unit `Shapes` | exit 0, `accepted`; `lint` = `{rawpaco <commit>, rawpaco_sha256 <sha256sum of the fake>, rules [the nine], gate [the five], reject true, hits []}`; rawpaco called with `--format=json --fail-on=warning --only=<the nine, comma-separated>` and the files `Shapes.pas`, `main.pas` | |
| GEN-LINT-006 | Gate hit, then repaired | gen.bb run | fake rawpaco reports DEFENSE-001 on its first call only; `GEN_RAWPACO_REJECT` unset | log: attempt 0 `lint` with detail `RAWPACO-DEFENSE-001 main.pas:9 except block is empty`, attempt 1 `accepted`; the second chat request ends with a user message containing that detail; record `accepted`, `repair_attempts` 1, `lint.hits` [] | default 1 |
| GEN-LINT-007 | Gate hit never repaired | gen.bb run | fake rawpaco always reports MEM-003; `GEN_RAWPACO_REJECT=1` | 4 log lines all `lint`; record `verify` `lint`, `lint.hits` the MEM-003 hit | |
| GEN-LINT-008 | Report only | gen.bb run | as 007 with `GEN_RAWPACO_REJECT=0` | 1 log line `accepted`; record `accepted`, `lint.reject` false, `lint.hits` the MEM-003 hit | the pool skips it (T26) |
| GEN-LINT-009 | Report-only rule with the gate on | gen.bb run | fake rawpaco always reports MEM-002 and HALLUC-001; reject on | `accepted` on attempt 0, both hits in `lint.hits` | |
| GEN-LINT-010 | Guard before any call | gen.bb run | `GEN_RAWPACO` a missing path; a file that is not executable; a bare name not on `PATH`; `GEN_RAWPACO_REJECT` `2`, `yes`, `1 `; a rawpaco that exits 2 on the rule probe (unknown rule id) | each exit 2 (stderr names `GEN_RAWPACO`, `GEN_RAWPACO_REJECT` or `rawpaco` and the probe's message); no `raw.jsonl`, no chat request | |
| GEN-LINT-011 | Path forms of `GEN_RAWPACO` | gen.bb run | the fake as an absolute path; relative to the working directory; a bare name found on `PATH` | each exit 0 with a `lint` field (rawpaco runs in another directory, so the path is resolved first) | relative, absolute, bare name |
| GEN-LINT-012 | rawpaco fails during a run | gen.bb run | fake rawpaco passes the probe, then exits 2 / prints no JSON | run stops: exit 4, stderr `rawpaco failed`; no record for the job | like a Converse failure |
| GEN-LINT-013 | The real rawpaco | lint-files | `GEN_TEST_RAWPACO` set: a program with an empty `except` and a `TStringList` created in the main block and never freed; a clean program that frees it in `finally` | first: `RAWPACO-DEFENSE-001` line 9 and `RAWPACO-MEM-003` line 6 (both gate); second: []; `rawpaco` commit of the binary's repository (7 hex digits, `-dirty` when its tree has changes) | skipped without the variable |
| GEN-LINT-014 | Oxygene not linted | gen.bb run | job of dialect `oxygene`, fake verifier `accepted`, `GEN_RAWPACO=<fake>` | `accepted`, no `lint` key, rawpaco not called after the probe | |
| GEN-LINT-015 | `family` shows rawpaco | gen.bb family | `GEN_RAWPACO=<fake>`; unset | line `rawpaco <path> <commit> reject 1`; `rawpaco -` | |

Also (T26 case table): GEN-FS-019, `pool` reports the entries without `lint`.
