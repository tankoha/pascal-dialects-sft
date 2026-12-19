# Cases — retrieval few-shot and the `pool` command of `gen/gen.bb` (T26)

Design: tch-fpc `docs/DESIGN.md` 8.20 ("Few-shot by retrieval", "Implementation
tasks": T26). DESIGN 8.18's task table has no T26 row; the acceptance oracle
of T26 is this table (written before the code, 2026-12-15). Run:
`bash tests/gen/run.sh` (Babashka, `clojure.test`; no network: the CLI cases
use a fake Ollama on 127.0.0.1 and a fake verifier script). Pure functions
in `gen/fewshot.bb`.

Fixtures: `<R>` is a temporary repository root under `work/` with the family
`m` of `family.cases.md` (allows `^mistral\.`, `^devstral`). The job `J` is
`{id unleashed-00007, dialect unleashed, task_type write, topic games,
features [unleashed.async unleashed.class], language en}`. Pool entries are
named by their source `data/m/runs/s0:unleashed-000NN`.

Selection rule (8.20): candidates are the pool entries of the job's dialect
that are not from the same job (the entry's `origin_job` equal to the job in
id, dialect, task type, topic, features and language). Order: Jaccard of the
`features` sets (the entry's `features`, else its `job.features`) highest
first; then the entry of the job's topic first; then MD5 (lower case hex) of
the job id, a tab and the entry's `source`, ascending. The first k
(`GEN_FEWSHOT_K`, default 2) are shown and listed in `generator.fewshot`.
The design says "MD5(job id ‖ record id)"; the source (`OUT:ID`) is used as
the record id because record ids repeat across runs, and the tab keeps
`a`+`bc` apart from `ab`+`c`.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-FS-001 | Jaccard of features | jaccard | `[a b]`/`[b c]`; `[a b]`/`[b a]`; `[a]`/`[c]`; `[]`/`[]`; `[a a b]`/`[b]`; `[Unleashed.class]`/`[unleashed.class]` | 1/3; 1; 0; 0; 1/2; 0 | names compared literally (case) |
| GEN-FS-002 | Tie key | tie-key | job id `unleashed-00001`, source `data/m/runs/r:unleashed-00002` | `29f64c563c96fab37f399cb80d9b908c` (from `printf 'unleashed-00001\tdata/m/runs/r:unleashed-00002' \| md5sum`) | oracle outside the code |
| GEN-FS-003 | Order: Jaccard, then topic | select-examples | job J; pool A `[async class]` parsing; B `[async]` games; C `[async]` parsing; D `[class match]` games; k = 5 | A, B, C, D: A (1) before B (1/2, same topic), B before C (1/2, other topic), D (1/3, same topic) last | Jaccard wins over topic |
| GEN-FS-004 | Ties by MD5 of job id and source | select-examples | three entries 00031, 00032, 00033, all `[async class]` games; job J, then J with id `unleashed-00008`; k = 3 | J: 00032, 00031, 00033 (md5 349f…, c4e1…, fbd8…); id 00008: 00032, 00033, 00031 (d350…, df96…, fe69…) | md5sum values in the test |
| GEN-FS-005 | Only the job's dialect | select-examples | entry E `[unleashed.async unleashed.class]` games with `job.dialect` objfpc, entry B (as 003); k = 2 | B only | |
| GEN-FS-006 | Never the same job | select-examples | entry F with `origin_job` = J; entry G with `origin_job` = J but task type `extend` (same id, another job); entry A; k = 2 | G, A (F excluded; G is not the same job) | same id ≠ same job |
| GEN-FS-007 | k and short pools | select-examples | pool of 003; k = 1, 2, 9; an empty pool | A; A, B; A, B, C, D; [] | fewer candidates than k: all |
| GEN-FS-008 | Order of the pool file does not matter | select-examples | pool of 003 + 004 in file order and reversed and shuffled (seed 1), k = 4, twice each | the same list every time | determinism (rerun) |
| GEN-FS-009 | Features of a static few-shot line | select-examples | an entry without `features` whose `job.features` is `[unleashed.async unleashed.class]`, one with `features [unleashed.async]`; k = 2 | the first (Jaccard 1) before the second (1/2) | the spec-v4 file works as a pool |
| GEN-FS-010 | Pool entries from a run | pool-entries | raw lines: accepted write (leak check on), its `-fix`, accepted with `generator.leak_check` false, accepted without it, accepted with `lint.hits` non-empty, accepted with `lint.hits` empty, `wrong-output`, a line without a record (`raw`) | 2 entries (the write and the empty-lint one), in raw order; skipped: fix 1, no leak check 2, lint 1, not accepted 2, bad features 0 (GEN-FS-021); each entry has `source` `OUT:ID` (OUT relative to the repository when under it, absolute otherwise), `generator`, `features` (the record's), `origin_job` (the record's job), `job` (id `example-001`, … ; features: the job's features the record lists, as `fewshot`), `reply` (the record in the reply format) | design: leak check on, no rawpaco hit |
| GEN-FS-011 | Pool refuses a model outside the family | pool-entries | an accepted record by `qwen3.8-27b-128k:latest` among good ones | throws, naming the source and the model | nothing written (CLI 012) |
| GEN-FS-012 | CLI `pool` | gen.bb | `bb gen/gen.bb pool OUT FILE` with OUT under `data/mistral/runs/` (the family from OUT), FILE relative (cwd the repository) and absolute (cwd `/tmp`); FILE outside `data/mistral/`; FILE that exists; `GEN_FAMILY=qwen`; a Qwen record in OUT | exit 0, FILE written, stdout `N entries in FILE`, the skipped counts and per dialect the feature, topic and task-type counts; outside → exit 2 `not under data/mistral/`; existing → exit 2 `exists`, file unchanged; qwen → exit 2 `historical`; Qwen record → exit 2, no file | relative and absolute path |
| GEN-FS-013 | CLI `run` with the pool | gen.bb | fake Ollama (model `devstral-small-2-64k:latest`) and fake verifier (always `accepted`); `GEN_FAMILY=mistral GEN_FEWSHOT_POOL=<pool under data/mistral/runs/>`, one job J; `GEN_FEWSHOT_K` unset, then `1` | exit 0; the record's `generator.fewshot` = the sources of 003's order, first 2 (unset: default 2), then first 1; the chat request has, after the system text, user/assistant pairs of exactly those entries (job line, reply) and then the job | default when unset |
| GEN-FS-014 | CLI guard of the pool | gen.bb | `GEN_FEWSHOT_POOL` a missing file; a file outside `data/mistral/` (`data-spec/repair-hints.edn`); a pool with a Qwen line; `GEN_FEWSHOT_K` `0`, `-1`, `two`, `2 ` | each exit 2 before any call (`no few-shot pool`, `not under data/mistral/`, `outside family`, `GEN_FEWSHOT_K`); no `raw.jsonl` | |
| GEN-FS-015 | CLI static few-shot unchanged without a pool | gen.bb | `GEN_FEWSHOT_POOL` unset, and set to the empty string: `family` | prints the static few-shot file (`fewshot-spec-v4.jsonl`, 11 examples) and `few-shot pool -`; with a pool set: `few-shot pool <file> N entries, k 2` | default when unset |
| GEN-FS-016 | CLI `pick` | gen.bb | `GEN_FEWSHOT_POOL=<pool> bb gen/gen.bb pick OUT` (OUT/jobs.edn with J and a job of another dialect with no pool entry), pool path bare file name relative to cwd | one line per pick: job id, source, Jaccard (3 decimals), `same-topic`/`other-topic`; the other job: `<id>\t-`; exit 0; no network | bare name |
| GEN-FS-017 | check-family resolves pool sources | check-family | a record whose `generator.fewshot` names a source found only in a second pool file `data/m/pools/q.jsonl` (not the family's `:pool`) | no hit; the same source absent from every pool and run → `unresolved` | retrieval records cite the stage-0 pool |
| GEN-FS-018 | CLI `pool` with no entry | gen.bb | OUT whose raw lines are only the not accepted, fix, no-leak-check and lint lines of 010 | exit 1, stderr `no entries`, the skipped counts printed, FILE not written | added 2026-12-15 after the pilot `pilot-devstral-hint` (no `generator.leak_check`, before T24) gave an empty pool file |
| GEN-FS-019 | `pool` reports entries without `lint` | gen.bb pool | OUT with 010's lines (two entries: one without `lint`, one with `lint.hits` empty) | stdout line `without lint (rawpaco not run): 1` | added with T27 (2026-12-15): a pool from a run without `GEN_RAWPACO` is not lint-checked |
| GEN-FS-020 | The features section | parse-features | `"a, b"`; `"a,b\n"`; `"a\nb"`; `"\n\na, b\n\nKey improvements:\n1. x, y"`; `"a\n\n---\n**Correction**: c, d"`; `""`; `"Unleashed.Class, a"` | `[a b]`; `[a b]`; `[a b]`; `[a b]`; `[a]`; `[]`; `[Unleashed.Class a]` | added 2026-12-15 after stage 0: 3 accepted records (00023, 00116, 00166) carried the generator's prose after a blank line as features; the section ends at its first blank line, ids are kept literally |
| GEN-FS-021 | `pool` skips a record with a malformed feature | pool-entries, gen.bb pool | 010's lines plus accepted records whose `features` hold `"unleashed.if-expr\n\nKey improvements: ..."`, `"Unleashed.Class"`, `"eliminating any real need"` (one each) | the three skipped as `bad-features` (3), the other counts as 010; CLI: the skipped line ends `, bad features 3` | a feature is a lower-case id `<dialect>.<name>` (`[a-z][a-z0-9-]*\.[a-z0-9-]+`); records made before the fix are not edited, they stay out of the pool |
| GEN-FS-022 | CLI `run` keeps only the features list | gen.bb run | fake Ollama replies with `### features\nunleashed.async, unleashed.class\n\nKey improvements:\n1. Added cthreads, lock` | the raw record's `features` = `[unleashed.async unleashed.class]` | the record as written, not only the pool |
| GEN-FS-023 | The features section ends at a fence or a heading | parse-features | `"```\na, b\n```"`; `"a, b\n```text\nunleashed-03206: accepted\n```"`; `"a, b\n### lint\nrawpaco commit 982e7197"`; `"```"`; `"a\n# note"` | `[a b]`; `[a b]`; `[a b]`; `[]`; `[a]` | added 2026-12-20 after stage 2: 51 of 1 113 records of the Mistral data set v1 had `` ``` `` (49), or a fenced line or a `### lint` block (one each) after the ids. A fence before the first id is skipped; the first fence or `#` line after an id ends the section. GEN-FS-020's inputs give the same results |
| GEN-FS-024 | The same rule on a stored features list | cut-features | `[a b "```"]`; `["```" a b "```"]`; `[a b "```text" "unleashed-03206: accepted" "```"]`; `[a b "### lint" "rawpaco commit 982e7197" "hits []"]`; `[a b]`; `[]` | `[a b]`; `[a b]`; `[a b]`; `[a b]`; `[a b]`; `[]` | a stored list is the section split at commas and line ends, so a fence or heading line is one item of it |
| GEN-FS-025 | CLI `clean-features` | gen.bb clean-features IN OUT | IN: three JSONL records, `features` `[A C "```"]` with `job.features [A C]`; `[A C]`; `[A "### lint" "hits []"]` | exit 0; OUT has three lines; line 2 byte-identical to IN's; lines 1 and 3 differ from IN only in the top-level `features` (`[A C]`, `[A]`), `job.features` unchanged; stdout `2 of 3 records cleaned` | for records made before GEN-FS-023 (user, 2026-12-20: "修正して整える"); the run's raw.jsonl is not changed, the data set input is cleaned |
| GEN-FS-026 | CLI `clean-features` usage | gen.bb clean-features | no OUT; IN missing | exit 2, stderr starts `usage:`; exit 1, OUT not written | |
