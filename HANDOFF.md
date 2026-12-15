# Handoff: pascal-dialects-sft-mistral

Japanese version: [HANDOFF_jp.md](HANDOFF_jp.md)

Read this first when resuming. Status at a glance: [progress.md](progress.md).

## What this is

`pascal-dialects-sft-mistral-v1`: the Pascal dialects SFT data set of tch-fpc's
`samples/qwen-lora`, made again so that **no record, prompt or example is
written by Qwen** (some people cannot use Qwen-derived material for security
reasons). Records by the local **devstral-small-2**, supported by **Mistral
Large 3** (a seed pool for retrieval few-shot). One dialect at a time,
**Unleashed Pascal first**. Checked with tch-fpc's verifier (compile, run,
exact output, heaptrc) and with **rawpaco** as a second, static check.

Published name (later): `datasets/Tankoha/pascal-dialects-sft-mistral-v1` on
Hugging Face. The Qwen data sets v1–v1.2 stay as they are.

## Where things are

| What | Where |
|---|---|
| Design and rationale | tch-fpc `docs/DESIGN.md` section **8.20** (Japanese: `DESIGN_jp.md`) |
| Generator driver | `gen/gen.bb`, families in `gen/family.bb`, retrieval few-shot in `gen/fewshot.bb` (tests `bash tests/gen/run.sh`) |
| Data specification | `data-spec/` (spec-v5 since 2026-12-15); repair hints `data-spec/repair-hints.edn` |
| Few-shot pool of the new family | `data/mistral/pools/fewshot-spec-v4.jsonl` |
| Verifier | `work/bin/qlora_verify` (`--leak-check`), built by `./build.sh` (until S5: tch-fpc `work/bin/T25-eval/`) |
| Tokenizer check before training | tch-fpc `qlora_tokenize --check` (T28); not here |
| Static checker | rawpaco, built from `7524a15` or later |
| Generated runs | tch-fpc `samples/qwen-lora/work/gen/` (not in git) |
| Qwen data sets v1–v1.2 (historical, mixed) | `data/qwen/` (since S3) |
| Family of the new data set | `data/mistral/family.edn` |
| Built data set | `data/mistral/dataset-v1/` |
| This directory | handoff and progress of this work only |

## Rules (from tch-fpc DESIGN 8.7 and 8.20)

- Claude writes the specification, code, error statistics and repair hints
  as prose. Claude never writes or edits a record, a prompt, a few-shot
  example or a pool entry.
- Every record goes through `gen/gen.bb`, so it carries `generator.*`, the
  few-shot ids and the verifier's outcome. A sub-agent may run the driver; it
  does not touch the records.
- The compiler is the judge. A clean rawpaco run never makes a record pass.
- User's house rules: Ollama service control and sudo are the user's; no
  Python or Node on the host; stop processes by PID; push only when asked.

## Decisions

- 2026-12-13: Unleashed first (user).
- 2026-12-13: **the four Unleashed repair hints in `gen/gen.bb` are kept as
  they are** (user). They are specification by the 8.7 rule; the card says
  the harness owner wrote them.
- 2026-12-13: **budget for stage 0 approved** (Mistral Large 3 seed pool,
  about $5–9) (user).
- 2026-12-13: this work's handoff and progress live in this directory,
  separate from tch-fpc's `docs/HANDOFF.md` (user).
- 2026-12-13: **devstral-small-2 is Apache-2.0** (checked by the user); the card
  says so next to Mistral Large 3.
- 2026-12-13: **rawpaco is a rejection gate** (user), from stage 0 on
  (`GEN_RAWPACO_REJECT=1`): a hit of MEM-001/003/004/005 or DEFENSE-001 on an
  accepted record gives the outcome `lint` and a repair request; MEM-002,
  SEC-001/002 and HALLUC-001 are report-only. Every hit in the pilot is still
  read; a false hit is reported to the user, who decides whether that rule
  leaves the gate.
- 2026-12-13: **split into `pascal-dialects-sft`, tch-fpc DESIGN 8.21** (user):
  the repository is `tankoha/pascal-dialects-sft`, public, created by the user
  (S1 starts from an empty repository). Questions 2–4 as proposed: this
  directory becomes the new repository's root `HANDOFF.md`/`progress.md`
  (with `_jp`) and the old directory is deleted; `eval/` moves too; the
  tokenizer check moves to tch-fpc's training side (T28). Recorded in tch-fpc
  commit `9486080` (#4).
- 2026-12-14: **this directory is the new repository** (user): branch
  `main`, remote `origin` = `tankoha/pascal-dialects-sft`; the handoff
  history stays. **GgufFile, GgufQuant and QwenTokenizer are copied for
  now** (user), so that S2 compares unchanged code; they leave with T28.
- 2026-12-14: **Hermes main agent is Mistral Large 3** (user). tch-fpc's
  `tasks/run-task.sh` defaults to GLM 5; the copy here,
  `tasks/run-task.sh`, defaults to `mistral.mistral-large-3-675b-instruct`.
  Never start a task with tch-fpc's script for this repository.
- 2026-12-14: **Hermes sub-agent is devstral-small-2** (user), in a profile of
  its own so that tch-fpc's runs keep theirs: `~/.hermes/profiles/pdsft`
  (clone of the default; `delegation.model: devstral-small-2-64k` on Ollama
  `localhost:11434`). `tasks/run-task.sh` runs there and refuses a Qwen
  sub-agent or hooks that are not allowlisted. **The user approves the six
  hooks in that profile once** (on a terminal: `hermes -p pdsft chat`).
- 2026-12-15: stage 0 (user): **fix the features parser before writing the
  pool** (GEN-FS-020–022), then **fill `match` first**: done with a fifth
  Unleashed repair hint in `data/mistral/family.edn` (on `match X with`) and
  `plan-more` FEATURES/TOPICS (Next 4).

## Open questions for the user

1. Later, not needed for Unleashed: the order of the other dialects
   (proposed: Oxygene, fpc-delphi, Delphi, objfpc), and whether a
   Mistral-family model is to be trained on the set (tch-fpc's training
   sample is `qwen35`-only).

## Next (local)

0. **The split, tch-fpc DESIGN 8.21 (all decided).** The data work moves
   into this repository, `tankoha/pascal-dialects-sft` (public; the user
   created it on GitHub). Steps S1–S5, then T26 and T27 here.
   - **S1 done (2026-12-14)**: commits `da29bdd` (verbatim copy of tch-fpc
     `9486080`) and `eb7040b` (build without tch-fpc). Units stay flat in
     `src/`, not in `verify/`, `dataset/`, `eval/` (`eval/src` already
     holds the task sources). `./build.sh` builds the three programs; with
     `bash .sdlc/ut-coverage.sh` all 331 UT pass and every unit of `src/`
     is at 100 % lines (without `QLORA_MODEL`). Pushed 2026-12-14.
   - **S2 done (2026-12-14)**: the same results as tch-fpc `9486080`, run
     side by side the same day.
     - UT: the 11 moved tests, the same passed tests (331, 0 errors, 0
       failures).
     - ITa T19, T20, T22, T24, T25 (`QLORA_MODEL` =
       tch-fpc's `build/models/Qwen3.5-0.8B-Q4_K_M.gguf`): the same
       summaries; T19's data set files, T20's `results.tsv` and `report.md`,
       T24's verifier outcomes byte-identical. **ITa-T24-001 is NG in both**
       (1 of 10 lines): the filter before T24 (`1a3fff7`) now gives
       `oxy-ok.pas` run-error 150, the .NET mismatch T25 fixed; not the
       split. The scripts now take the old units and M5's answers from
       `TCH_FPC` (default `../tch-fpc`) and need no libtch.
     - M5: all 1 840 replies rejudged by `qlora_eval`: `results.tsv`
       byte-identical to M5's (`report.md` differs only in H49, since M5's
       was rebuilt with `--speed-ratio 0.875`).
     - v1.2: `qlora_dataset` with the arguments of tch-fpc's
       `work/dataset-v1.2/run.sh` (tokenizer check included, 35 min), then
       `make-v12.bb`: the run's five files and data set v1.2's five files
       byte-identical.
   - **S3 done (2026-12-14)**: tch-fpc's `samples/qwen-lora/data/dataset-v1`,
     `-v1.1`, `-v1.2` (14 files, 60 MB) copied from `9486080` into
     `data/qwen/` with `git archive`. All 14 byte-identical: the git blob
     hashes equal those of `9486080`'s tree, and `cmp` with tch-fpc's working
     tree finds no difference (no tch-fpc commit after `9486080` touches the
     data). Added `data/qwen/family.edn` (historical and mixed, allows
     `^qwen` and `^mistral\.`; the v1.2 manifest has 4 991
     `qwen3.8-27b-128k:latest` and 64 `mistral.mistral-large-3-675b-instruct`)
     and `data/mistral/family.edn` (allows `^mistral\.` and `^devstral`,
     `:gen-model` `ollama:devstral-small-2-64k:latest` as in
     `pilot-devstral-hint`, `:pool` the planned
     `data/mistral/pools/fewshot-spec-v4.jsonl`). Keys: `:family`,
     `:historical`, `:allow`, `:gen-model`, `:pool`, `:hints`,
     `:card-notes`, `:data-sets`. **The `:allow` patterns are strings**, not
     `#"..."`: `gen.bb` reads EDN with `clojure.edn`, which has no regex
     literal; S4 compiles them with `re-pattern`. The Hugging Face data sets
     are unchanged. Not pushed.
   - **S4 done (2026-12-14, T29)**: written by Claude directly (`gen.bb` is
     harness code, not a Hermes task). `gen/family.bb` (pure functions)
     and the guard in `gen/gen.bb`:
     - Every command needs `GEN_FAMILY=<family>` or an OUT under
       `data/<family>/runs/`; both must agree; names compared literally;
       paths normalised (`..`, symbolic links). A refusal exits 2.
     - `GEN_MODEL` defaults to the family's `:gen-model` (no built-in
       default any more), the few-shot file to its `:pool`.
     - `run` refuses, before any call: a model the family does not allow, a
       few-shot file outside `data/<family>/`, **a missing few-shot file**
       (it used to run silently without examples; `GEN_FEWSHOT=0` for
       none), and any example by a model not allowed. `fewshot` refuses a
       source record by such a model and writes nothing then.
     - **A historical family (`qwen`) refuses `plan`, `plan-more`, `run`,
       `fewshot`**; `stats`, `quota`, `reverify`, `check-family` work.
     - New commands: `check-family DIR` (every `*.jsonl` of DIR and the
       pool: a record's model, each `generator.fewshot` source looked up in
       the pool's `:source`, then in `OUT/raw.jsonl`; unknown origin is a
       hit; exit 1 on hits, historical: report only, exit 0) and `family`
       (what is in effect).
     - `data-spec/fewshot.jsonl` moved unchanged (`git mv`) to
       `data/mistral/pools/fewshot-spec-v4.jsonl`; the repair hints moved
       out of the code to `data-spec/repair-hints.edn` (patterns as
       strings, generated from the old definition; SHA-256 of patterns and
       texts equal to the old code's, checked by the test). The spec stays
       spec-v4 (no content changed).
     - `data-spec/` is now read from the repository root, so `gen.bb` runs
       from any working directory.
     - Tests: `tests/gen/cases/family.cases.md` (GEN-FAM-001–021, written
       first), `bash tests/gen/run.sh`: 21 tests, 86 assertions, all pass.
     - Real data: `GEN_FAMILY=mistral check-family data/mistral/pools`
       0 hits; tch-fpc's `work/gen/pilot-devstral-hint` 0 hits (its few-shot
       sources resolve through the pool); `GEN_FAMILY=qwen check-family
       data/qwen/dataset-v1.2` 22 754 hits, all "few-shot … unresolved"
       (the pilots' raw runs stay in tch-fpc; no model hit), report only.
     - Not wired yet: the data set step runs `check-family` first and stops
       on a hit (8.21). `qlora_dataset` is Pascal; the call belongs in the
       build script of step 7 below.
   - **S5 and T28 done (2026-12-14)**. In tch-fpc (not pushed): `8d566db`
     T28, `qlora_tokenize --check REF MODEL DATA...` (a data set against a
     `/tokenize` reference; v1.2 against its 27B reference 5 055 / 5 055),
     and `7b71f28` S5 (1 631 moved files removed after comparison with this
     repository, `eval/work/` too by the user's decision; `samples/qwen-lora/pdsft.sh`
     and README point here; its reused work scripts read this repository's
     data sets, `eval/` and `work/bin/` binaries; UT gate there 693/693).
     Here (T28's second half, user's OK 2026-12-14): `qlora_dataset` lost
     `--model`/`--ref-tokens` (now unknown options) and the reasons
     `tokenizer`, `tokenizer: no reference`; the card says `Tokenizer check:
     by the training side.` `GgufFile`, `GgufQuant`, `QwenTokenizer`, their
     UT, case tables, fixtures and the T01/T02/T05 documents removed (equal
     to tch-fpc's). UT-DatasetCli-108 retired, 111 and 112 added (Sonnet
     sub-agent); T19 ITa: no model any more, `x-tokenizer` now `accepted`
     (17 of 33). Copied from tch-fpc: the T06 ITa cases and evidence, the
     result rows of the moved units (`test-results/ut.md`, `ita.md`, new
     here) and BUG-001/002/003/010/011 (`docs/defects.md`, new here).
     UT gate 190/190, 100 % lines; ITa gate 43/43 run, 42 OK, 1 NG:
     ITa-T24-001 (BUG-012: the pre-T25 comparison filter cannot run
     Oxygene on this host; known since tch-fpc local session 19).
     v1.2 rebuilt without the check (`work/v12-rebuild/`): `valid.jsonl`
     identical; one record differs, `unleashed-00345` (raw line 1304) was
     rejected `verify: wrong-output` (5 503 accepted, 33 rejected; with the
     check 5 504 and 32), while verified alone it was accepted 3 of 3
     times. Isolated (`work/u345-probe.sh`, `.txt`): the program pushes
     0..9 from a `for parallel` loop onto a locked stack and prints it in
     pop order, unsorted, so its output depends on thread scheduling; built
     with the verifier's compiler and flags, stdout to a file: 34 of 300 runs alone and 6 of
     300 with all CPUs busy differed from `expected_stdout` (e.g.
     `1 9 8 7 6 5 4 3 2 0`). The record is in the train split of v1, v1.1
     and v1.2 (accepted once each time). The card differs only there and in
     the tokenizer line; `data/qwen/` v1.2 is unchanged (no record touched).
     All `unleashed.parallel` (185) and `unleashed.async` (198) records of
     v1.2 (`work/par-scan/`, built as the verifier does, run 1000 times
     each, 4 at a time, stdout and stderr through a pipe as the verifier's
     `poUsePipes`/`poStderrToOutPut`): 12 gave output other than
     `expected_stdout` at least once, 11 in train and `unleashed-01203-fix` in valid (corrected 2026-12-15; written "all in train" before). Parallel: 00261 (69),
     00345 (62), 00568 (40), 01677 (10), 00868 (7), 00076, 00712 (5 each),
     00004, 00004-fix, 00784 (4 each); async: 01203-fix (5), 01203 (3).
     The outputs differ between runs (order, totals, counts, a state name);
     00261 also shares the globals `EqPos` and `P` between iterations
     (values like `role=min`). Only 00345 and 00261 were read. With stdout
     to a file instead, async records that print from their tasks change
     order (01143 1000/1000, 00164 421/1000; 0/200 each through a pipe):
     FPC's `Output` is per thread. The verifier runs each record once, so
     such records pass by chance; no record touched. The data
     specification already asks for a fixed output order
     (`data-spec/dialects.md`, unleashed rules).
     Hermes runs only through `tasks/run-task.sh` (profile `pdsft`); push
     only when the user asks.
1. **T26** in `gen/gen.bb`: retrieval few-shot (`GEN_FEWSHOT_POOL`,
   `GEN_FEWSHOT_K` default 2, selection by `features` Jaccard, then topic,
   ties by MD5(job id ‖ record id), never the same job; `generator.fewshot`)
   and a `pool` command that writes the pool file from an accepted run.
   **Done 2026-12-15** (written by Claude directly; not committed):
   - `gen/fewshot.bb` (pure): `select-examples` takes the pool entries of
     the job's dialect, drops one whose `origin_job` equals the job (id,
     dialect, task type, topic, features, language; the same id alone is
     not the same job), orders by Jaccard, then same topic, then MD5 of
     `<job id>\t<source>`. **The source `OUT:ID` stands for "record id"**:
     record ids repeat across runs; the tab keeps `a`+`bc` from `ab`+`c`.
     An entry without `features` (a static few-shot line) uses its
     `job.features`, so the spec-v4 file also works as a pool.
   - `gen/gen.bb`: `GEN_FEWSHOT_POOL=F` replaces the static file (empty =
     unset; refused before any call when missing, outside `data/<family>/`,
     holding an example by a model not allowed, or with a `GEN_FEWSHOT_K`
     that is not a positive whole number). `generator.fewshot` lists the
     chosen sources, as before. `pool OUT FILE`: a new FILE under
     `data/<family>/` from OUT's records that are accepted, not fix
     records, with `generator.leak_check` true and no `lint.hits` (T27
     must keep that key); a record by a model not allowed stops it; no
     entry left → exit 1, nothing written. It prints the skipped counts
     and per dialect the feature, topic and task-type counts (the stage-0
     coverage target). `pick OUT` prints the examples each job of
     `OUT/jobs.edn` would get (no call). `family` prints the pool and k.
   - `gen/family.bb`: `check-family` resolves `generator.fewshot` sources
     through every `data/<family>/pools/*.jsonl`, not only `:pool`.
   - Tests: `tests/gen/cases/fewshot.cases.md` (GEN-FS-001–018, written
     first; 018 added after the pilot below), `tests/gen/fewshot_test.bb`;
     `bash tests/gen/run.sh`: T29 21 tests / 86 assertions, T26 18 / 109,
     all pass. The `run` case uses a fake Ollama (http-kit on 127.0.0.1)
     and a fake verifier: the record's `generator.fewshot` and the chat
     request's example pairs are exactly the expected entries, k 2 and 1.
   - Real data: `pick` on `pilot-devstral-hint`'s 20 jobs with the spec-v4
     file as pool: 40 lines, identical on a rerun; rows checked by hand
     (e.g. job 00008 `async`+`inline-var`, functional → pilot3:00008
     Jaccard 1, same topic). `pool` on that run: 0 entries (24 lines: 11
     not accepted, 4 fix, 9 accepted **without `generator.leak_check`**,
     the run is older than T24) → exit 1. `check-family`: 0 hits on
     `data/mistral/pools` and on the pilot.
   - Not done: no positive `pool` on real records (none exist with the
     leak check; stage 0 makes them); no generation with a pool. tch-fpc
     DESIGN 8.18 has no T26 row; the case table is the oracle, and 8.20's
     "record id" reads as the source (above), a note for the design.
2. **T27** in `gen/gen.bb`: rawpaco after acceptance
   (`GEN_RAWPACO=<binary>`, `GEN_RAWPACO_REJECT=0/1`, record field `lint`
   with commit, rules and hits; outcome `lint` when rejecting).
   **Done 2026-12-15** (written by Claude directly; not committed):
   - `gen/lint.bb`: rawpaco runs on an accepted record's sources (units
     sorted, then `main.pas`, as written for the verifier) with
     `--format=json --fail-on=warning --only=` MEM-001…005, DEFENSE-001,
     SEC-001/002, HALLUC-001. Gate: MEM-001/003/004/005, DEFENSE-001.
     Exit 0/1 is a result; any other exit or no JSON array stops the run
     (exit 4, `rawpaco failed`). rawpaco prints a banner line on stdout
     before the JSON; the parser skips it.
   - `gen/gen.bb`: `GEN_RAWPACO` (a path, or a bare name on `PATH`;
     resolved to an absolute path because rawpaco runs in the work
     directory), `GEN_RAWPACO_REJECT` 1 (default, per the decision) or 0.
     Before the first call: the binary exists and is executable, and a
     probe with the driver's arguments passes (an older rawpaco without
     MEM-005 exits 2 on `--only` and is refused). With reject on, a gate hit
     gives outcome `lint`, detail `<rule> <file>:<line> <message>; ...`,
     and **the general repair request** ("The reply was not accepted (lint
     …)"): no new prompt text was written; a wording of its own is the
     user's call, as for `flaky-output`. The record (and its `-fix`
     record) stores `lint` = `{rawpaco <commit, -dirty>, rawpaco_sha256,
     rules, gate, reject, hits}`. **Oxygene is not linted** (not measured
     there). `family` prints the rawpaco line. `pool` (T26) keeps `lint` on
     its entries and prints `without lint (rawpaco not run): N`.
   - rawpaco has no `--version`: the commit is that of the git tree
     holding the binary (`7524a15` here; the binary's mtime, Dec 13 17:32,
     is after the MEM-005 sources and the tree is clean), plus the
     binary's SHA-256.
   - Tests: `tests/gen/cases/lint.cases.md` (GEN-LINT-001–015, written
     first) and GEN-FS-019; `tests/gen/lint_test.bb` with a fake rawpaco
     script; `GEN_TEST_RAWPACO=~/claude-work/rawpaco/src/rawpaco bash
     tests/gen/run.sh`: T29 21/86, T26 19/111, T27 15/94 (013 real), all
     pass; without the variable 013 is skipped.
   - Real data (`work/t27/pilot-lint.*`, `pilot-leak.*`): the accepted
     records of `pilot-devstral-hint` with rawpaco `7524a15` and with
     `work/bin/qlora_verify --leak-check`. Gate hits: 00011 MEM-003
     `Account` (heaptrc leak 1), 00012 MEM-003 ×3 `Account1..3` (leak 3),
     00018 MEM-004 `FItems` without destructor (leak 2); all read, all real
     leaks, no false hit. The 5 others clean; of those, 00001 leaks 2
     blocks that rawpaco misses, and 00020 is now `flaky-output` 35/100
     (T30). That pilot ran before T24, so its 9/20 counts records that
     today's driver rejects (leak, lint, flaky).
   - Not done: no generation run with rawpaco on (Ollama/Bedrock); the
     wording of a `lint` repair request (user).
3. **T30** (tch-fpc DESIGN 8.18, user's decision 2026-12-15): the verifier
   runs a concurrent program (`for parallel`, `async`, `await`, `lock(`,
   `TThread`, `BeginThread` in its source) up to N times (`--repeat N`,
   default 100); a differing output is `flaky-output`. Needed before any
   data set is built (step 7). Then data-spec → spec-v5 (README, spec.md
   section 8, and `verify: flaky-output`).
   **Done 2026-12-15** (not committed): docs `T30-*`, ITa `tests/ita/T30-run.sh`
   (12/12 OK; the 12 v1.2 records with the default: 00261, 00568, 00868,
   00076, 00784 `flaky-output`, 00345 `wrong-output` on its first run, 6
   accepted). spec-v5 **done 2026-12-15** (not committed): README (heading,
   spec-v5 row, few-shot file and pool under `data/mistral/pools/`), spec.md
   section 8 (retrieval, leak check, repeated runs, rawpaco and `lint`) and the
   `lint` field of section 2; version headings of spec.md, dialects.md,
   topics.md. gen.bb has its own repair request for
   `flaky-output` since `1734f47` (wording drafted by Devstral; the `lint`
   repair request is still the general one, its wording is the user's).
   Note: `qlora_dataset` does not run rawpaco and does not read a record's
   `verify`, so the data set build must start from records gen.bb accepted
   (a `lint` record would otherwise pass the verifier again).
4. **Stage 0**: plan Unleashed jobs for Mistral Large 3 that cover the pool
   target (each of the 8 Unleashed features in ≥ 5 records, each topic ≥ 2,
   write/extend/convert/unit present; about 60–80 records), leak check on;
   run; `pool` → pool file. Only records with no rawpaco hit enter the pool.
   **Run 2026-12-15 (Claude, local); first stopped short of the target, then filled (below)**:
   `data/mistral/runs/stage0` (not in git), Mistral Large 3, static
   few-shot `fewshot-spec-v4.jsonl`, hints, leak check, rawpaco `7524a15`
   with reject 1, 3 workers, seeds 20261215/16/17. 240 jobs (20 + 100 +
   120), 120 accepted (50 %; trial 20: 60 %), 65 fix records; final
   outcomes: accepted 120, compile-error 66, wrong-output 36, timeout 7,
   no-sections 5, run-error 3, flaky-output 2, leak 1. 769 logged calls
   (3.2 per job, 6.4 per accepted) plus at most 3 lost on a first start
   with a relative VERIFY path (the verifier runs in another directory;
   VERIFY must be absolute): about $5.0. rawpaco: 0 gate hits on any
   attempt (no `lint` outcome); 1 report-only hit on an accepted record,
   00008 SEC-001 on `'Data from source ' + IntToStr(...)`, a **false hit**
   (the word "from" read as SQL); `pool` skips the record. flaky-output:
   7 attempts, 2 final records. Trial pool (`stage0/pool-trial3.jsonl`,
   119 entries, not the pool file): write 80, extend 15, convert 16,
   unit 8; features async 10, autofree 19, class 21, collections 22,
   exception 33, generic 12, if-expr 20, inline-var 23, interpolation 30,
   **match 1**, method-pointer 9, parallel 10; topics all ≥ 4 except
   **games 1, text-report 1**. Why short: of 22 accepted `match` jobs
   only 1 kept `match` (Large 3 drops it after compile errors; 36 of the
   90 compile errors of `match` jobs are `":" expected but ... found`);
   games 1/14 and text-report 1/8 accepted. More jobs of the same plan
   would not reach 5 `match` within the budget. **Defect found and fixed
   (user: "fix the parser first")**: `parse-record` (gen.bb) took
   everything after `### features`, so 3 accepted records (00023, 00116,
   00166) carry prose ("Key improvements: ...") as features, and the
   pool's example reply (`reply-text`, fewshot.bb) would have shown it.
   Now `parse-features` (fewshot.bb) keeps the section up to its first
   blank line, split at commas and line ends; `pool` skips a record with a
   feature that is not a lower-case id (`bad features`), so the 3 records,
   not edited, stay out. Cases GEN-FS-020–022 (written first; 010's skipped
   map gained `bad-features 0`); `bash tests/gen/run.sh` with the real
   rawpaco: T29 21/86, T26 22/125, T27 15/94, all pass. One invented id,
   `unleashed.set-enum` (id form, so it passes), stays in.
   **Filling the gaps (user: "fill match first")**: a fifth Unleashed
   repair hint in `data/mistral/family.edn` `:hints` (not in data-spec/):
   on `":" expected but "WITH" found` it says `match X of ... _: ... end`,
   with one expression and one statement example, and to keep the
   `match`; both forms checked with `~/unleashed/fpc` (the `with` form
   gives the message; the hint's one-line forms compile and print).
   `plan-more` gained `[FEATURES [TOPICS]]` after TYPES (`-` = default):
   the first feature of each new job, and the topic, in turn; unknown ids
   and topics refused; the default draws unchanged (stage 0's 240 jobs
   rebuilt identically). Cases `tests/gen/cases/plan.cases.md`
   GEN-PLAN-001–005 (written first), `tests/gen/plan_test.bb` in
   `run.sh`: T29 21/86, T26 22/125, T27 15/94, plan 5/42, all pass.
   Batch 4: 30 jobs with `unleashed.match` first (seed 20261218): 12
   accepted, 8 of them keep `match`; 108 calls, 20 with the new hint.
   Batch 5: 40 jobs on games, text-report (seed 20261219): 12 accepted.
   **Totals: 310 jobs, 144 accepted (46 %), 77 fix records; outcomes
   accepted 144, compile-error 89, wrong-output 50, timeout 13,
   no-sections 8, run-error 3, flaky-output 2, leak 1; 1 025 logged calls
   + at most 3 lost ≈ $6.7.** rawpaco: still 0 gate hits on any attempt,
   1 report-only hit (00008 SEC-001, false). flaky-output: 7 attempts, 2
   final records.
   **Pool file `data/mistral/pools/stage0-spec-v5.jsonl` (rewritten from
   all 310 jobs; not committed): 140 entries**; skipped: not accepted 166,
   fix 77, lint 1, bad features 3; all with `lint`. Task types write 94,
   extend 17, convert 19, unit 10. Features async 11, autofree 23,
   class 21, collections 25, exception 37, generic 13, if-expr 24,
   inline-var 29, interpolation 36, match 9, method-pointer 10,
   parallel 11 (and one invented `unleashed.set-enum`). Topics: algorithms
   7, containers 8, dates 7, errors 10, floating 9, functional 7, games 8,
   generics 16, geometry 4, matrices 8, numbers 7, objects 5, parsing 8,
   records 11, simulation 6, state 4, strings 8, text-report 7. **The
   target is met** (every feature ≥ 5, every topic ≥ 2, the four types);
   more than the 60–80 planned, since `pool` takes every eligible record.
   `check-family data/mistral/pools`: 0 hits.
5. **Stage 1**: the 20 jobs of `work/gen/pilot-devstral-hint` with the pool
   (k = 2: `GEN_FEWSHOT_POOL=<stage-0 pool>`, check first with `pick`).
   Compare with that run's 9/20. Measure accepted, calls per
   accepted record, near-duplicates of the examples, rawpaco hits (read
   every one). A false rawpaco hit goes to the user (see Decisions).
6. **Stage 2**: full Unleashed run, the v1 quota (900 non-fix, 8.16's type
   and topic quotas, fix cut to 15 %). Estimate about 60–70 h; the user stops
   `qwen-pascal-lora.service` first.
7. `qlora_dataset` into `data/mistral/dataset-v1/`, card, Hugging Face config
   `unleashed` (the user pushes).

## Session log

### Cloud design session (2026-12-13)

Design written as tch-fpc DESIGN 8.20 (commit `3ac28a9` on branch
`claude/modest-rubin-d5h0jz`). The user answered: hints kept, stage-0
budget approved, and asked for this separate directory. Later the same day:
devstral-small-2 licence confirmed (Apache-2.0), rawpaco made a rejection gate. Nothing
implemented, nothing generated. Then the user proposed
splitting the data work into its own repository; the plan is DESIGN 8.21,
all of whose questions the user answered as proposed.

### Local session (2026-12-14)

S1 of the split: copied the shared parts from tch-fpc `9486080`, built
them without tch-fpc and libtorch, ran the UT (331 pass, 100 % lines).
Nothing pushed.
S2: UT, the five ITa, M5 rejudged and v1.2 rebuilt, all the same as tch-fpc.
S3: data sets v1–v1.2 copied into `data/qwen/` (byte-identical), the two
`family.edn` written. Nothing generated; no record touched.
S4 (T29): the family layer in `gen/gen.bb` (`gen/family.bb`, guard,
`check-family`, `family`), few-shot file and repair hints moved, 21 tests
pass. Nothing generated.
S5 and T28: tch-fpc removed the moved files and got `qlora_tokenize
--check`; here the builder lost the tokenizer check and the three units
left. Nothing generated; no record touched.
Temp clean-up (2026-12-14, user's decision): `qlora_dataset` and
`qlora_eval` remove each record's / reply's work directory right after it
and the work root `<temp>/qlora-*-<pid>` at the end, also after exit 1
(a v1.2 run had left 3.6 GB in `/tmp`); `RemoveTree` no longer follows a
symbolic link to a directory (it emptied the target). UT gate 193/193,
100 % lines; ITa T19, T20, T22 OK, no `/tmp/qlora-*` left.
