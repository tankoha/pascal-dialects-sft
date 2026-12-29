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
| Built data set | `data/mistral/dataset-v1/` (Unleashed), `data/mistral/dataset-v1-oxygene/`, `data/mistral/dataset-v1-objfpc/`, `data/mistral/dataset-v1-fpc-delphi/` |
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
- 2026-12-16: stage 1 (user): **copies are final** (no repair;
  `GEN_COPY_REPAIR=1` repairs), and **stage 2 uses the static few-shot**:
  the family's file `data/mistral/pools/fewshot-spec-v4.jsonl` (the same 3
  Unleashed examples for every job, `GEN_FEWSHOT_POOL` not set), not the
  retrieval pool. With the same gates static gave 8/20 (`stage1-static`)
  against 9, 7, 6, 8 with retrieval: no difference in yield; static was
  the fastest run (31 min, 54 s per call) (Next 5, 6).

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
   **Run 2026-12-15 (Claude, local)**: `data/mistral/runs/stage1` (not in
   git), `jobs.edn` copied unchanged from tch-fpc
   `samples/qwen-lora/work/gen/pilot-devstral-hint` (its raw.jsonl and
   log.jsonl no longer exist; only the 9/20 of tch-fpc HANDOFF remains);
   `pick` checked first (`work/stage1-pick.txt`: every job gets 2 entries,
   Jaccard 1.0 for most, same topic in 7 of 40). devstral-small-2-64k,
   pool `stage0-spec-v5.jsonl` (k = 2), hints, leak check, rawpaco
   `7524a15` with reject 1, 2 workers, absolute VERIFY;
   `qwen-pascal-lora.service` stopped by the user first (it held 15.5 of
   17 GB on each GPU). 10:11–10:45, 34 min.
   **12/20 accepted (60 %)** + 3 fix records; final outcomes accepted 12,
   compile-error 3, wrong-output 3, leak 1, timeout 1. 56 calls, **4.7 per
   accepted record**, 72 s mean latency; logged outcomes compile-error 26,
   accepted 12, wrong-output 11, leak 3, run-error 2, flaky-output 1,
   timeout 1; hints fired twice. The 9/20 of `pilot-devstral-hint` was
   before T24/T27/T30 (no leak, lint or flaky gate): with today's gates
   off this run would have had up to 14 (00002 failed leak on all three
   repairs; 00009's attempt 2 was flaky 2/100).
   **rawpaco**: 0 hits of any rule on any accepted record (all 15 `lint.hits`
   empty), no `lint` outcome in the log, so no false hit to read.
   **flaky-output**: 1 attempt (00009, 2/100), 0 final records.
   **`match`**: 0 of 3 jobs kept it (00017 accepted without it; 00005,
   00012 wrong-output).
   **Copies of the examples** (`work/stage1-dup/`, the computation of
   qlora_dataset: 5-gram Jaccard of the normalised fenced blocks):
   3 of the 12 accepted answers are ≥ 0.5 against an example they were
   shown: 00010 **1.000** (stage0 00070: prompt and answer copied
   verbatim, English for a `ja` job), 00018 0.988 (stage0 00222: a convert
   whose source is the example's program), 00016 0.543 (stage0 00232, an
   extend of the example's program). The rest ≤ 0.415 (00006); against
   the whole pool no other pair ≥ 0.5. Since pool records go into the data
   set, qlora_dataset would drop these 3: **9 distinct records, the same
   as 9/20**, and 3/12 copies is "many" in 8.20's sense.
   **Defect found (not fixed, reported)**: 00010 copied the example in its
   first repair (the attempt 0 was a CSV parser with a compile error), so
   `unleashed-00010-fix` pairs the broken CSV parser with the unrelated
   generic stack (Jaccard 0.023; the other fix records 0.973 and 0.817,
   stage 0's lowest 0.231). gen.bb makes a fix record from any accepted
   repair and checks neither its relation to the broken source nor the
   language of the job.
   Decision for the user: the rule (not worse than 9/20) keeps retrieval
   on the raw count, but not after the copies are removed (9 = 9). Options:
   static few-shot from the pool (8.20's fallback), or retrieval with a
   copy check in gen.bb (reject an answer ≥ 0.5 against a shown example
   and a fix record whose answer is unrelated to its source), or both.
   **Copy gate added (user: "A: 写しの門", 2026-12-15; not committed)**:
   `gen/copy.bb` repeats qlora_dataset's measure byte for byte
   (`ExtractBlocks`, `NormalizeSource`, `LexTokens`, FNV-1a 64 of 5-grams,
   Jaccard; UTF-8 bytes); `run` compares an accepted answer with the answer
   section of every example shown for the job, and 0.5 or more gives the
   outcome `copy` (detail `answer is <J> similar to example <n>
   (<source>)`) and the general repair request (a wording of its own is the
   user's call, as for `lint`); `GEN_COPY_CHECK=0` turns it off; records
   carry `generator.copy_check`; `family` prints the gate. Cases
   `tests/gen/cases/copy.cases.md` GEN-COPY-001–007 (written first; 001's
   values printed by `work/copy-oracle/oracle`, a program over
   `DatasetFilter`, on fixtures `tests/gen/fixtures/copy/`); `run.sh`: T29
   21/86, T26 22/125, T27 15/94, plan 5/42, copy 7/40, all pass. Real data:
   the 24 accepted-answer/shown-example pairs of stage 1 give the same
   values (3 decimals) as `work/stage1-dup`, and the gate hits exactly
   00010 (1.000), 00018 (0.988), 00016 (0.543); stage 0's 144 accepted
   answers against the 3 static examples: 0 hits (max 0.303). Not done:
   the fix-record defect above (a fix record whose answer is unrelated to
   its broken source) is not checked by the copy gate; stage 1 not rerun
   with the gate.
   **Rerun with the copy gate (user: "流し直す", 2026-12-15; Claude,
   local)**: `data/mistral/runs/stage1-copy` (not in git), `jobs.edn` of
   `stage1` unchanged, every other setting as in `stage1` (`family`:
   `copy check on (Jaccard >= 0.5)`). 11:19–12:21, 62 min.
   **7/20 accepted (35 %)** + 2 fix; final outcomes accepted 7,
   compile-error 4, copy 2, leak 2, wrong-output 2, run-error 2,
   no-sections 1. 71 calls, **10.1 per accepted** (stage1: 12/20, 4.7),
   104 s mean latency; logged outcomes compile-error 28, wrong-output 12,
   copy 7, accepted 7, leak 6, no-sections 5, run-error 5, flaky-output 1;
   hints fired twice.
   **`copy`**: 7 attempts on 2 jobs, **0 repaired into a non-copy**:
   00006 copied stage0 00138 on all 4 attempts (0.582 each time; in
   `stage1` the same job was accepted at 0.415), 00016 copied stage0 00232
   on attempts 1–3 (0.598 each). The general repair request gives the
   model only `The reply was not accepted (copy answer is 0.582 similar to
   example 1 (data/mistral/runs/stage0:...))`, and devstral returned
   nearly the same reply each time. A wording of its own (write a
   different program than the examples) is the user's call.
   **Final accepted against the shown examples**: max 0.086 (00008 against
   stage0 00068); against the whole pool max 0.117. rawpaco: 0 hits (all 9
   accepted `lint.hits` empty, no `lint` outcome). flaky-output: 1 attempt
   (00009, 9/100), 0 final (00009 accepted on the next repair).
   `match`: 00005 and 00017 accepted with `match` in features, 00012
   run-error.
   **Fix records unrelated to their broken source** (counted, not fixed):
   1 of 2, `unleashed-00013-fix` (Jaccard 0.005; 00011-fix 0.658): the
   geometry job's rectangle-overlap program failed twice (`Max` not
   found) and the repair returned a GCD program, so the accepted 00013
   itself is off its job (topic geometry, `ja` job, English GCD prompt).
   Same pattern as 00010 in `stage1` (1 of 3 there). Not a copy of an
   example (max 0.014), so the copy gate does not see it.
   Others: 00003 no-sections on all 4 attempts (6 000 output tokens each,
   310 s: the reply hit the length limit).
   Reading: jobs flip between the two runs (now accepted: 00005, 00009;
   now failed: 00001, 00006, 00010, 00014, 00015, 00016, 00018), so 20
   jobs separate 9 and 7 only weakly; but the gate cost 7 calls and gave
   no record back, and 1 of the 7 accepted is off-task. Not worse than
   9/20 is not met (7 < 9).
   **Copy repair request (user: "専用の文面を作る", 2026-12-15; not
   committed, not run yet)**: a `copy` now gets its own repair request,
   `copy-repair-text` in `gen/copy.bb`: it names the example (its number
   and the id of its job line, e.g. `example-001`), the similarity and the
   0.5 threshold, says the examples show only the format, asks for a
   different program (own idea, structure, names, output), for an extend
   or convert job a base program of its own, and a new expected_stdout;
   after a copy of the same example it adds "Your previous reply was a
   copy too". GEN-COPY-008/009 added; `tests/gen/run.sh` all pass
   (copy 9 tests / 58 assertions). Whether it repairs devstral's copies
   is not measured: that needs another stage 1 run.
   **Rerun with the copy repair request (user: "流し直す", 2026-12-15;
   Claude, local)**: `data/mistral/runs/stage1-copy2` (not in git), jobs and
   settings as in `stage1-copy` (`family`: `copy check on`). 12:38–13:19,
   41 min.

   | | stage1 | stage1-copy | stage1-copy2 |
   |---|---|---|---|
   | copy gate / its repair request | off / – | on / general | on / own |
   | accepted (non-fix) | 12 (9 without copies) | 7 | **6** |
   | fix records | 3 | 2 | 3 |
   | calls, per accepted | 56, 4.7 | 71, 10.1 | 71, **11.8** |
   | mean latency | 72 s | 104 s | 67 s |
   | `copy` attempts (jobs) | – | 7 (2) | 3 (1) |
   | repaired into a non-copy | – | 0 | **0** |
   | final accepted vs shown examples, max | 1.000 | 0.086 | 0.280 |
   | rawpaco hits | 0 | 0 | 0 |
   | flaky-output attempts / final | 1 / 0 | 1 / 0 | 0 / 0 |
   | fix records unrelated to their source | 1 of 3 | 1 of 2 | **0 of 3** |

   Final outcomes: accepted 6, compile-error 7, wrong-output 5, leak 1,
   copy 1; logged: compile-error 46, wrong-output 12, accepted 6, copy 3,
   timeout 3, leak 1; one hint. **`copy`**: only 00010, which wrote a CSV
   parser that failed to compile (attempt 0), then on attempt 1 copied
   stage0 00070 (1.000, as in `stage1`), and after the own repair request
   came back at 0.597 and 0.597 (attempts 2, 3): the request moved the
   answer but not under 0.5; the final record is `copy`. 00016 and 00018,
   copies in `stage1`, were accepted on attempt 1 without a copy (0.151,
   0.114 against their shown examples). Against the whole pool the max is
   0.377 (00018 against stage0 00227). Fix records: 00011-fix 0.314,
   00013-fix 0.945, 00014-fix 0.732, all the same program as their broken
   source. 00006: timeout on attempts 0–2 (10 s), compile-error last.
   `match`: none kept (00005, 00012 compile-error, 00017 wrong-output).
   Reading: the accepted jobs differ from run to run (stage1 without
   copies: 01 06 08 11 13 14 15 17 19; stage1-copy: 05 08 09 11 13 17 19;
   stage1-copy2: 04 11 13 14 16 18); only 11 and 13 are accepted in all
   three. 20 jobs are too few to separate 9, 7 and 6, but none of the gated
   runs reaches 9, the copy repair request turned 0 of 3 copies into a
   record, and calls per accepted record more than doubled (stage 2's
   60–70 h estimate assumed 7.3).
   **Failures of the three stage 1 runs (user: "失敗の中身を調べる",
   2026-12-16; Claude)**: the generator settings are identical in all
   three (model digest, temperature 0.7, the same two examples per job), so
   12/7/6 is sampling spread (13 of 20 jobs change result between runs).
   The first attempt is a compile error in 12, 12, 16 of 20 jobs; the
   errors are spread: missing `uses` (`TList`, `TStringList`, `Max`,
   `StrUtils`, `specialize`), `library` as an identifier (all three runs),
   duplicate identifiers from case (`Result`/`RESULT`, `book`/`Book`),
   `Random`/`Randomize` arguments, assorted syntax errors. Wrong output:
   white space and column widths, wrongly predicted values, real number
   format; 00009 prints random numbers. Scripts in `work/fail/`.
   **Defect fixed (user: "直す")**: the unit job 00020 failed all 9
   attempts of the three runs with `Illegal unit name: TrafficLightUnit
   (expecting PROGRAM)`: devstral puts `{$mode unleashed}` above `unit X;`
   (the spec says below; FPC compiles both), and `verify` took a block for
   a unit only when `unit` came first, so the unit became `main.pas`. Now
   `unit-name` skips white space and comments (directives included) first,
   as `qlora_dataset` does. GEN-BLK-001–006 (`tests/gen/blocks_test.bb`),
   `tests/gen/run.sh` all pass. Replaying 00020's last answer of
   `stage1-copy2` with the real verifier: the unit is found and the record
   now fails on a repairable error (`Sleep` not found). Not committed.
   **Rerun with the unit fix (user: "流し直す", 2026-12-16; Claude,
   local)**: `data/mistral/runs/stage1-unit` (not in git), gen.bb at
   `bb50277`, jobs and settings as in `stage1-copy2` (`family`: `copy check
   on`). 00:17–01:01, 44 min.

   | | stage1 | stage1-copy | stage1-copy2 | stage1-unit |
   |---|---|---|---|---|
   | copy gate / repair request / unit fix | off / – / no | on / general / no | on / own / no | on / own / yes |
   | accepted (non-fix) | 12 (9 without copies) | 7 | 6 | **8** |
   | fix records | 3 | 2 | 3 | 5 |
   | calls, per accepted | 56, 4.7 | 71, 10.1 | 71, 11.8 | 69, **8.6** |
   | mean latency | 72 s | 104 s | 67 s | 72 s |
   | `copy` attempts (jobs) | – | 7 (2) | 3 (1) | 4 (1) |
   | repaired into a non-copy | – | 0 | 0 | **0** |
   | final accepted vs shown examples, max | 1.000 | 0.086 | 0.280 | 0.415 |
   | rawpaco hits | 0 | 0 | 0 | 0 |
   | flaky-output attempts / final | 1 / 0 | 1 / 0 | 0 / 0 | 2 / 1 |
   | fix records unrelated to their source | 1 of 3 | 1 of 2 | 0 of 3 | **0 of 5** |
   | `Illegal unit name` in the log | 2 | 3 | 4 | **0** |

   Final outcomes: accepted 8, compile-error 4, leak 3, wrong-output 3,
   flaky-output 1, copy 1; logged: compile-error 34, wrong-output 17,
   accepted 8, leak 4, copy 4, flaky-output 2; one hint.
   **Unit jobs**: `Illegal unit name` is gone; neither was accepted.
   00020: compile-error (`TrafficLightUnit.pas(25,5)`: `Sleep` not found;
   the unit is now its own file), then wrong-output on attempts 1–3 (the
   program prints the light changes; output differs from expected_stdout).
   00019: compile-error (`CSVParser.pas(50,11)`: no member `AddStrings`),
   wrong-output twice, leak 3 at the end.
   **`copy`**: only 00018, a copy of stage0 00102 at 1.000 on all 4
   attempts (880 output tokens each, the same reply four times, the first
   one already a copy): the own repair request did not move it at all.
   Final accepted against the shown examples: max 0.415 (00016 against
   stage0 00232; the same value as 00006 in `stage1`); against the whole
   pool the same. Fix records 0.476–0.971, all the same program as their
   source. flaky-output: 00009 on attempts 2 and 3 (7/100, 39/100), the
   final record is `flaky-output` (the job prints sums from parallel
   work). `match`: 00017 accepted with `match`; 00005 compile-error,
   00012 leak.
   Reading: accepted jobs per run: stage1 without copies 01 06 08 11 13 14
   15 17 19; stage1-copy 05 08 09 11 13 17 19; stage1-copy2 04 11 13 14 16
   18; stage1-unit 03 04 06 07 13 15 16 17. Only 13 is accepted in all
   four; 16 of the 20 jobs were accepted at least once; 02, 10, 12 and 20
   never. 8 is still below 9; the four runs give 9, 7, 6, 8 distinct
   records from the same jobs, so the difference to 9/20 is within the
   spread. Copy repairs: 0 of 3 copied jobs over three gated runs.
   **Copies are final (user: "写しは修復せず落とす", 2026-12-16; not
   committed)**: a `copy` now ends the job without a repair request (in
   the three runs with the gate no repair turned a copy into a record;
   `stage1-unit` 00018 returned the same copy, 1.000, on all 4 attempts,
   3 calls spent for nothing). `GEN_COPY_REPAIR=1` brings back the repair
   with `copy-repair-text`. The record says `generator.copy_repair`;
   `family` prints `copy check on (Jaccard >= 0.5), no repair` (or
   `, repaired`). GEN-COPY-010/011 added, 005/009 run with
   `GEN_COPY_REPAIR=1`; `tests/gen/run.sh` all pass.
   **Static few-shot run (user: "固定の例で試行", 2026-12-16; Claude,
   local)**: `data/mistral/runs/stage1-static` (not in git), the jobs of
   `stage1`, **no `GEN_FEWSHOT_POOL`**: every job is shown the family's
   static file `fewshot-spec-v4.jsonl`, its 3 Unleashed examples
   (pilot3 00008, pilot2 00013, pilot3 00019; Mistral Large 3), the
   example condition of `pilot-devstral-hint`. Otherwise as `stage1-unit`
   at `48e4150` (`family`: `few-shot pool -`, `copy check on (Jaccard >=
   0.5), no repair`). 01:40–02:11, 31 min.

   | | stage1 | stage1-copy | stage1-copy2 | stage1-unit | stage1-static |
   |---|---|---|---|---|---|
   | examples | pool, k=2 | pool, k=2 | pool, k=2 | pool, k=2 | **static 3** |
   | copy gate / on a copy | off | general repair | own repair | own repair | **no repair** |
   | accepted, copies removed | 9 (12 − 3) | 7 | 6 | 8 | **8** |
   | calls, per accepted | 56, 6.2 | 71, 10.1 | 71, 11.8 | 69, 8.6 | 67, **8.4** |
   | wall time, per accepted | 34 min, 3.8 | 62 min, 8.9 | 41 min, 6.8 | 44 min, 5.4 | 31 min, **3.9** |
   | `copy` (attempts) | (3 uncaught) | 7 | 3 | 4 | **1** |
   | final accepted vs shown examples, max | 1.000 | 0.086 | 0.280 | 0.415 | **0.155** |
   | rawpaco hits | 0 | 0 | 0 | 0 | 0 |
   | flaky-output attempts / final | 1 / 0 | 1 / 0 | 0 / 0 | 2 / 1 | 2 / 0 |
   | fix records unrelated to their source | 1 of 3 | 1 of 2 | 0 of 3 | 0 of 5 | **0 of 5** |
   | first attempt a compile error | 12 | 12 | 16 | 14 | 16 |

   (stage1's 6.2 calls per accepted counts the 9 distinct records; with
   the 3 copies it was 4.7.) Final outcomes: accepted 8, compile-error 7,
   wrong-output 2, run-error 1, timeout 1, copy 1; logged: compile-error
   39, wrong-output 9, accepted 8, run-error 4, flaky-output 2, timeout 2,
   leak 2, copy 1; 4 hints. **`copy`**: 00013 (geometry, `ja`), attempt 0,
   0.974 against static example 2 (`work/gen/pilot2:unleashed-00013`, the
   job of the same id in an earlier pilot); the job ended there. Accepted
   jobs: 01 02 04 08 09 12 15 18; **02 and 12 for the first time** (never
   accepted in the four pool runs). flaky-output: 00004 (attempt 2, 3/100)
   and 00008 (attempt 0, 3/100), both accepted later. Fix records
   0.552–0.940. `match`: none kept (00005 run-error, 00017
   compile-error; 00012 accepted without it). Unit jobs: 00019 and 00020
   compile-error. Against `pilot-devstral-hint` (9/20, same 3 examples and
   the 4 data-spec hints): that run had no leak check, no rawpaco, no
   repeated runs (flaky-output), no copy gate, no `match` hint and the old
   unit detection.
   Reading for 8.20's decision: with today's gates static few-shot gives 8,
   the four pool runs 9 (with 3 copies before the gate), 7, 6, 8. The
   pool does not come out better than static; it brings copies (3 to 4
   attempts per run against 1) and costs at least as many calls per
   record. 20 jobs per run cannot separate 6–9, so no run shows either
   way as worse beyond the spread.
   **Fix record check (user: "検査を足す", 2026-12-16; commit 1572178)**:
   a `fix` record is written only when its broken source and the accepted
   answer are related: the copy gate's 5-gram Jaccard at `GEN_FIX_MIN` or
   above (default 0.1). On the 18 fix records of the five stage 1 runs the
   two unrelated ones scored 0.023 (`stage1` 00010-fix) and 0.005
   (`stage1-copy` 00013-fix), the 16 related ones 0.314–0.973. The
   accepted record says `generator.fix_similarity` and
   `generator.fix_written`; `family` prints `fix check: Jaccard >= 0.1`.
   GEN-FIX-001–007 (`tests/gen/fix_test.bb`); `tests/gen/run.sh` all pass.
   Not checked: whether the accepted record itself is on its job (stage1-copy
   00013 answered a geometry job with a GCD program).
6. **Stage 2**: full Unleashed run, the v1 quota (900 non-fix, 8.16's type
   and topic quotas, fix cut to 15 %), with the **static few-shot**
   (decision 2026-12-16: `GEN_FEWSHOT_POOL` not set, the family's
   `fewshot-spec-v4.jsonl`), the copy gate without repair, rawpaco, leak
   check, two workers. Estimate from `stage1-static` (8/20 = 40 %, 8.4
   calls and 3.9 min wall time per accepted record): about 2 250 jobs and
   **about 60 h**; at the slowest stage 1 rate seen since the unit fix
   (5.5 min, `stage1-unit`) about 80 h. The fix record check is in
   (`GEN_FIX_MIN` 0.1, decision 2026-12-16); fix records are cut to
   15 % after the run.
   The user stops `qwen-pascal-lora.service` first.
   **Started (user: "段階 2 に進んで", 2026-12-16 03:39; Claude, local)**:
   `data/mistral/runs/stage2` (not in git), `plan unleashed=3000` seed 2
   (write 1950, extend 450, convert 300, unit 300), `work/stage2-run.sh`:
   `run ... "" 2 900` (no MAX, two workers, TARGET 900), rawpaco,
   static few-shot. After 3 jobs Ollama answered job 00004 with `HTTP 500
   {"error":"prediction aborted, token repeat limit reached"}` (devstral
   repeating itself) and gen.bb stopped the run (exit 4), as for every
   Ollama failure (`work/stage2-run-1.out`). **Model abort (user: "直して
   再開")**: that reply is now the job's outcome `model-abort` (detail:
   the body), no repair, the run goes on; every other Ollama failure still
   stops it. GEN-ABORT-001–003 (`tests/gen/abort_test.bb`; 001 and 002
   failed before the fix); `tests/gen/run.sh` all pass. Restarted 03:46
   (00004 redone: compile-error); at the first check 3 of 9 jobs accepted,
   no rawpaco hit. Running; `bb gen/gen.bb stats data/mistral/runs/stage2`.
   **Progress 09:11**: 202 jobs, 73 accepted (36 %), 44 fix records (none
   dropped by the fix check), 9.6 calls and about 4.5 min per accepted
   record (about 67 h for 900), no rawpaco hit, no model-abort. Yields by
   type: write 42 %, extend 33 %, convert and unit 20 %: `quota` expected
   convert and unit to end about 60/105 with their 300 jobs.
   **More convert and unit jobs (user: "convert と unit のジョブを足す")**:
   `plan-more unleashed=800 ... 3 convert,unit` appended 400 convert and
   400 unit jobs (`unleashed-03001`–`03800`; 3 800 jobs in all; the list
   before is `work/stage2-jobs-3000.edn`); `quota` then expected every
   type to reach its quota (convert and unit 150 at 21 %). The running
   `run` reads jobs.edn only at its start and was not stopped (the new jobs
   come last anyway): `work/stage2-chain.sh` waits for it and, when it
   ended with exit 0, starts `work/stage2-run.sh` once more (output
   `work/stage2-run-2.out`; otherwise that file says it did not restart).
   **Progress 15:32**: 435 jobs, 155 accepted (36 %), 83 fix records,
   about 4.6 min per accepted record. Accepted per topic from text-report 2
   (2 of 16 jobs, 12.5 %) and records 4 (4 of 17) to floating 13.
   **Weak topics first (user: "text-report と records のジョブを足す",
   "先頭に入れる機能")**: appended jobs would run after about 3 400 others,
   when the task-type quotas are nearly full. `plan-more` with
   `GEN_PLAN_FIRST=1` writes the new jobs before the old ones (unset, empty,
   0: appended; other values exit 2); GEN-PLAN-006–009
   (`tests/gen/plan_test.bb`, failed before the code); `tests/gen/run.sh`
   all pass. `GEN_PLAN_FIRST=1 plan-more unleashed=300 ... 4 - -
   text-report,text-report,records`: 200 text-report and 100 records jobs
   (`unleashed-03801`–`04100`, default type mix; 4 100 jobs in all; list
   before: `work/stage2-jobs-3800.edn`). The run and the chained restart
   were stopped (two jobs in progress lost; raw.jsonl 522 lines, all
   valid; output before: `work/stage2-run-1b.out`) and the run started
   again at 15:40; its first jobs were 03801–03804.
   **Progress 23:25**: 692 jobs, 212 accepted (31 %), 114 fix records, 11.6
   calls per accepted record, no rawpaco hit, no model-abort. The topic jobs
   (since 15:40: 253 jobs, 57 accepted, about 8 min per accepted record):
   text-report 29 of 169 (17 %), records 27 of 84 (32 %); accepted per
   topic now 6 (errors, functional, games) to 31 (records, text-report).
   The extend yield fell from 35 % to 26 %: `quota` expected extend 131/158,
   short about 102 jobs.
   **More extend jobs (user: "extend のジョブを足してください")**: `plan-more
   unleashed=200 ... 5 extend` appended 200 extend jobs (`unleashed-04101`–
   `04300`; 4 300 jobs in all; list before: `work/stage2-jobs-4100.edn`);
   `quota` then expected extend 184/158. Appended, not first: only extend,
   handed out while its quota is open. The run was not stopped;
   `work/stage2-chain.sh` waits for bb PID 213761 and restarts the run
   once when it ended with exit 0 (`work/stage2-run-2.out`). Pass it the
   bb PID: `pgrep -f "gen.bb run"` also matches the shell that launched it.
   **Progress 2026-12-17 07:16**: the 300 topic jobs are done (64 accepted,
   21 %); back on the first list since about 01:30 (246 jobs after 00439,
   90 accepted, 37 %, about 4 min per accepted record). In all 985 jobs,
   310 accepted (31 %), 161 fix records (none dropped by the fix check),
   3 464 calls, no rawpaco hit, no model-abort. `quota`: write 214/532
   (expected 715), extend 42/158 (199), convert 34/105 (253), unit 20/105
   (149): every type expected to reach its quota. Accepted per topic from
   games and dates 8 to records 42. About 40 h left at this rate (end about
   2026-12-18 23:00). `stats` shows two jobs with 5 and 6 calls: 00440 and
   00441, in progress when the run was stopped at 15:40; their calls from
   before the stop stay in log.jsonl.
   **Progress 2026-12-18 00:37**: 1 573 jobs, 516 accepted (33 %), 272 fix
   records (none dropped), 5 515 calls, no rawpaco hit, no model-abort;
   since 07:16 206 accepted in 17 h 21 min, about 5.1 min per accepted
   record. `quota`: write 359/532 (expected 750), extend 67/158 (199),
   convert 56/105 (262), unit 34/105 (159). Accepted per topic from
   parsing 17 to records 54 (cap 60). One job ended `no-program` (00697:
   replies without a Pascal block, an outcome gen.bb already had). About
   32 h left (end about 2026-12-19 08:00–09:00).
   **Progress 2026-12-18 03:28**: 1 680 jobs, 545 accepted (32 %), 284 fix
   records (none dropped), no rawpaco hit, no model-abort; since 00:37 29
   accepted in about 2 h 50 min (about 5.9 min per accepted record).
   `quota`: write 379/532 (expected 744), extend 69/158 (190), convert
   59/105 (256), unit 38/105 (165). Accepted per topic from functional 18
   to records 57 (3 below the cap of 60). 355 left, 30–35 h (end about
   2026-12-19 09:00–14:00).
   **Progress 2026-12-18 08:43**: 1 875 jobs, 619 accepted (33 %), 320 fix
   records, no rawpaco hit, no model-abort; since 03:28 74 accepted in about
   5 h 15 min (about 4.3 min per accepted record). `quota`: write 424/532
   (expected 727), extend 80/158 (190), convert 70/105 (257), unit 45/105
   (169). records reached the topic cap (61: a job in flight when it hit 60
   was accepted too), so no more records jobs are handed out; the fewest
   are dates 20, functional 22, games 23, parsing 23. 281 left, about 20 h
   (end about 2026-12-19 05:00).
   **Progress 2026-12-18 13:17**: 2 063 jobs, 690 accepted (33 %), 346 fix
   records, no rawpaco hit, no model-abort; since 08:43 71 accepted in about
   4 h 34 min (about 3.9 min per accepted record). `quota`: write 469/532
   (expected 730), extend 92/158 (199), convert 79/105 (264), unit 50/105
   (171). Fewest per topic: games 24, dates 27, parsing 27, functional 28.
   210 left, about 14 h (end about 2026-12-19 03:00); write is likely to
   fill first, after which mostly extend and unit (lower yield) are left,
   so the end may slip to the morning.
   **Progress 2026-12-18 21:10**: 2 348 jobs, 796 accepted (34 %), 392 fix
   records, no rawpaco hit, no model-abort; since 13:17 106 accepted in about
   7 h 54 min (about 4.5 min per accepted record). write is full (532/532)
   and gets no more jobs; convert 99/105 (expected 288), extend 107/158
   (200), unit 58/105 (173). Fewest per topic: games 27, dates 32,
   functional 34; numbers 57, floating 56 and errors 55 near the cap. 104
   left, mostly extend and unit: about 370 jobs at about 1.7 min a job,
   about 10 h (end about 2026-12-19 07:00–08:00).
   **Progress 2026-12-19 01:03**: 2 474 jobs, 831 accepted (34 %), 399 fix
   records, no rawpaco hit, no model-abort; since 21:10 35 accepted in 126
   jobs over about 3 h 53 min (about 6.7 min per accepted record, slower
   now that only extend and unit are left). write 532/532 and convert
   106/105 are full (one over: a job in flight when the quota filled);
   extend 126/158, unit 67/105. records 61, floating 60 and numbers 60
   have reached the topic cap; fewest are games 29, dates 34, objects 37,
   functional 37. The running run read jobs.edn before the 200 extend
   jobs were appended: it still has 73 extend jobs (about 22 accepted at
   30 %, short of 32) and 449 unit jobs (enough). When nothing more can be
   handed out it ends with exit 0, and the chain restarts it on the
   appended extend jobs (04101-) for the last 10 or so (checked in
   gen.bb `run` and work/stage2-chain.sh). About 265 jobs at about 1.85 min
   a job (end about 2026-12-19 09:00–10:00).
   **Progress 2026-12-19 07:36**: the run started 15:40 ended 2026-12-19
   06:32 with exit 0 ("open: unleashed extend 141/158 (no job left that
   could fill it)"); the chain restarted it at 06:32 (bb PID 3930787,
   output work/stage2-run-2.out) on the appended extend jobs. 2 660 jobs,
   890 accepted (33 %), 413 fix records, no rawpaco hit, no model-abort.
   write 532/532, convert 106/105, unit 105/105 full; extend 147/158 (108
   jobs left). Topics at the cap: records 61, strings, errors, floating,
   numbers, containers 60; fewest games 32, dates 39, matrices 40,
   functional 40. 10 left, about 37 jobs (end about 2026-12-19
   08:30–09:00); the chain ends with the run.
   **Stage 2 ended 2026-12-19 09:53** (exit 0, work/stage2-run-2.out): 2 718
   jobs, 902 accepted (33 %), 420 fix records, 9 459 requests (96.2 M input,
   5.9 M output tokens), no rawpaco hit, no model-abort. write 532/532,
   extend 159/158, convert 106/105, unit 105/105 (one over: jobs in flight
   when a quota filled). Failures: compile-error 1 228, wrong-output 260,
   run-error 139, timeout 86, leak 55, copy 24, flaky-output 12,
   no-sections 11, no-program 1. Per topic from games 32 to records 61.
   **Top-up of the topics below 50 (user: "50件以下の話題のジョブを足す",
   2026-12-19)**: games 32, dates 39, matrices 41, functional 42,
   algorithms 44, objects 45, parsing 46, simulation 48, generics 48 (65
   short of 50). Each already had 77–91 queued jobs; only games (yield
   24 %) and dates got more: `plan-more unleashed=70 ... 6 <types> - games`
   and `unleashed=20 ... 7 <types> - dates` (04301–04390; types in turn
   10 write, 3 extend, 2 convert, 2 unit, as the 50:15:10:10 shares; before:
   work/stage2-jobs-4300.edn). The run is work/stage2-topup.sh (output
   work/stage2-run-3.out, started 15:07, bb PID 204779), gen.bb unchanged:
   TARGET 1000 only opens the task-type quotas, `GEN_TOPIC_SLACK=0.899`
   makes the topic cap ceil(0.899 x 1000 / 18) = 50, so only those 9
   topics get jobs and at most 65 are added (at most about 967 accepted).
   About 220 jobs, end expected about 22:00. Then: fix records cut to
   15 %, Next 7.
   **Top-up ended 2026-12-19 20:50** (exit 0): 194 jobs, 67 accepted; all 9
   topics reached 50 (dates and simulation 51: a job in flight). Stage 2 in
   all: 2 912 jobs, 969 accepted (33 %), 453 fix records; per topic 50–61.
   Per task type write 591, extend 159, convert 113, unit 106: 59 of the 67
   were write, so write rose from 59 % to 61 %. The "SHORT" lines of
   `quota ... 1000` come from the TARGET used only to open the quotas.
   Generation is done; next: fix records cut to 15 %, then Next 7.
7. `qlora_dataset` into `data/mistral/dataset-v1/`, card, Hugging Face config
   `unleashed` (the user pushes).
   **Done 2026-12-20 (user: "fixを減らす", "Next 7 に進む", "修正して整える";
   Claude, local)**. Scripts and intermediate files in
   `work/mistral-dataset-v1/` (not in git):
   - `prep.bb`: the accepted records of stage 2, line for line, without the 7
     records of `exclude-flaky.tsv` and their fix records; fix records cut to
     15 % as tch-fpc's v1 (`samples/qwen-lora/work/dataset-v1/prep.bb`: the
     first round(0.15/0.85 x non-fix) by MD5("v1fix:"id)): 962 non-fix, 170
     of 449 fix kept, 1 132 lines (`raw.jsonl`).
   - **features defect** (found in the first build): 51 records of the data
     set had `` ``` `` (49), a fenced line (`unleashed-03206`) or a `### lint`
     block (`unleashed-00305`) after their ids in `features`; devstral fenced
     the ids or went on after them, and `parse-features` kept every item.
     Fixed by `cut-features` (gen/fewshot.bb: a fence before the first id is
     skipped, the first fence or `#` item after an id ends the list), used by
     `parse-features`, and the command `gen.bb clean-features IN OUT` for
     records made before (an unchanged line is copied byte for byte, a changed
     one differs only in the top-level `features`, checked by parsing it
     again). GEN-FS-023 to 026 (case table first, failing before the code);
     `tests/gen/run.sh` all pass (fewshot 26 tests, 150 assertions). The run's
     raw.jsonl is unchanged; `raw-clean.jsonl` (52 of 1 132 lines changed) is
     the builder's input.
   - **Flaky records** (found by building twice): `unleashed-00347` and
     `-02258` print dice results after `Randomize` (wrong-output in one build,
     accepted in the other), `-03965` too (accepted in both by chance),
     `-02704` flaky-output in one build only, `-00664`, `-01780`, `-02535`
     flaky in both: the 7 of `exclude-flaky.tsv`, as v1's file of that name.
     The third build's verify rejects are the 3 wrong-output records of every
     build (00377, 02638, 03061); no timeout.
   - `run.sh`: `qlora_dataset --spec-version spec-v5 --eval eval-pascal.jsonl`
     (the first 200 lines of `eval/tasks.jsonl`, byte-identical to v1's
     eval-pascal.jsonl) with the six skill directories as `--leak-dir`,
     `--seed 1`; about 47 min on one core, no GPU. 1 111 of 1 132 accepted
     (train 1 055, valid 56; 98.1 %): write 549/29, extend 149/8, fix 161/9,
     convert 98/5, unit 98/5. Rejected: near-duplicate 14, verify 3, dialect
     2 (objfpc), duplicate 1, leak-eval 1. Non-fix per topic 44 (games) to 60;
     `unleashed-01106-fix` kept though its base was a near-duplicate.
   - `make-docs.bb` (every number computed from the files): copies `out/`'s
     train, valid and manifest into `data/mistral/dataset-v1/` with `card.md`
     (a header on generator, few-shot, hints and who wrote them, checks,
     quotas, exclusions, the features cleaning, per topic and per feature
     counts, then the builder's card), and prepares
     `work/hf/pascal-dialects-sft-mistral-v1/` (README with config
     `unleashed`, LICENSE and `.gitattributes` from the v1 repository,
     `data/unleashed/`). `data/mistral/family.edn` `:data-sets
     ["dataset-v1"]`; `check-family data/mistral/dataset-v1`: 0 hits.
   - Not changed: `unleashed.dynarray` and `unleashed.record` (one record
     each) are well-formed ids not in dialects.md, kept as the model's claim;
     108 records do not list every feature their job asked for (not checked).
   - **The user's step**: create `datasets/Tankoha/pascal-dialects-sft-mistral-v1`
     on Hugging Face, read the README, push the folder.
   - **Published 2026-12-20 (the user)**: the user created the repository and
     pushed from a clone, `work/hf/repo-mistral-v1` (the prepared folder
     copied over the repository's initial commit; the three jsonl files as
     LFS, `.gitattributes` = HF's plus `*.gguf` and `*.jsonl` as in v1).
     Hugging Face `main` = `ede083b` ("Add config unleashed: 1,111 Unleashed
     Pascal samples by devstral-small-2"), checked with `git ls-remote`.
     Config `unleashed`: train 1 055, validation 56. No default config yet;
     `all` once every dialect is in (DESIGN 8.20).
8. **Oxygene** (user: "次は Oxygene に進む", 2026-12-20; Claude, local). The
   user chose Oxygene next (question 1) and a devstral-only pilot ("devstral
   だけ"), not the DESIGN 8.20 comparison with Large 3.
   - Host check: `qlora_verify --dialect oxygene` accepts the few-shot example
     `oxygene-00004`, about 13 s a record; gen.bb verifies Oxygene one at a
     time (`oxy-lock`), so two workers do not speed up the verification.
     The family's few-shot file has two Oxygene examples (Mistral Large 3);
     the leak check and rawpaco do not apply to Oxygene.
   - **Pilot 1** `data/mistral/runs/oxy-pilot` (`plan oxygene=20` seed 1,
     `work/oxy-pilot-run.sh`, 03:55–04:27): 6/20 accepted (30 %) + 3 fix,
     67 calls (11.2 per accepted), 53 s a call; finals compile-error 7,
     wrong-output 6, copy 1; extend 0/3, unit 0/2.
   - **Defect found (user: "失敗を調べる")**: no wrong-output repair got the
     actual output (0 of 15): `actual-output` rebuilds the Oxygene program
     and runs it without T25's runtime pin, so the run ends with exit 150
     (the build names .NET 10.0.16, the flatpak has 10.0.15; BUG-012's
     cause). Fixed (user: "両方して再試行"): `gen/oxygene.bb`
     `pin-runtime-config` (every `"version": "A.B.C"` to `A.B.0`, as
     `PinRuntimeConfig`), applied to `Bin/Ex.runtimeconfig.json` before the
     run.
   - **Three hints** in `data/mistral/family.edn` `:hints "oxygene"` (Claude,
     as specification; each checked on Elements 14 in `work/tmp.oxyprobe.*`:
     the wrong form gives the message, the hinted form is accepted):
     `got binary integer number` (`%` starts a binary literal; use `mod`),
     `-> expected but => found` (lambdas `x -> x * 2`), `Unknown identifier
     "Sqrt"` and other math names (`Math.Sqrt(x)` ...). `family` prints
     `repair hints oxygene 10, unleashed 5`; card note updated.
   - Tests: `tests/gen/cases/oxygene.cases.md` GEN-OXY-001 to 006 (case
     table first; 10 assertions failed before the code), `oxygene_test.bb`
     (GEN-OXY-003 runs a fake Ollama with the real verifier and flatpak, the
     actual `0\n` reaches the repair request; skipped without them);
     `tests/gen/run.sh` all pass.
   - **Pilot 2** `oxy-pilot2` (the same 20 jobs, 04:59–05:53): 7/20 (35 %)
     + 4 fix, 68 calls; every wrong-output repair had the actual output
     (3/3), no final wrong-output; the hints fired 12 times, but compile
     errors ended 11 jobs (a fixed error gives way to the next one; four
     jobs repeated one error 4 times; no-sections 4 times in one job).
     Output tokens almost doubled (39 k to 70 k).
   - Both pilots (40 results): unit 0/4, `oxygene.linq` 0/8, `oxygene.loop`
     0/6, `collections` 1/6, `generic` 1/6, `lambda` 5/8; topics state and
     simulation 0/4; only 3 jobs accepted twice; 7 changed between runs. One
     job's own prompt asks for user input (`oxygene-00004`, Nim).
   - Estimates: devstral alone about 2 800 jobs and **about 125 h**; Large 3
     (stage 0: 46 %, 7.1 calls per accepted, $0.0065 and 4 s a call) about
     $40–60 and 1–1.5 days, bounded by the serial Oxygene verification.
   - **Decision (user, 2026-12-20): devstral first, the cells it leaves open
     to Mistral Large 3.** Started 06:04: `data/mistral/runs/oxy-stage2`,
     `plan oxygene=3000` seed 2 (write 1950, extend 450, convert 300, unit
     300), `work/oxy-stage2-run.sh` (`run ... "" 2 900`, output
     `work/oxy-stage2-run.out`), bb PID 1513649; `qwen-pascal-lora.service`
     inactive. Hand-over, when write is full and mainly hard cells are
     left: stop the run by PID, `GEN_PLAN_FIRST=1 plan-more` jobs for the
     open cells, run again in the same OUT with
     `GEN_MODEL=mistral.mistral-large-3-675b-instruct` (Bedrock; an expired
     session stops the run with exit 4, a restart resumes). The records
     carry their generator, so the card can count per model.
   - **Progress 2026-12-20 12:04** (6 h after the start): 198 jobs, 78
     accepted (39 %, above the pilots' 30–35 %), 43 fix records, 673
     requests (8.6 per accepted record; 6.6 M input, 0.45 M output
     tokens). Failures: compile-error 98, wrong-output 16, run-error 2,
     copy 2, no-sections 1, timeout 1. `quota ... 900`: write 49/532 (yield
     38 %, expected 735), extend 11/158 (37 %, 165), convert 8/105 (40 %,
     120), unit 10/105 (56 %, 167): every type expected to reach its quota.
     Per job feature (accepted/jobs, non-fix): event 5/33 and collections
     7/33 lowest, loop 11/32, linq 13/33, interpolation 19/33 highest;
     unit, linq and loop (0 in the pilots) are now accepted. Accepted per
     topic from algorithms, games, matrices 1 to containers and generics 8.
     About 33 jobs and 13 accepted an hour (about 4.6 min per accepted
     record): 822 left, about 63 h (end about 2026-12-23 03:00), half the
     pilots' estimate; the end may slip when mostly weak cells are left.
   - **Progress 2026-12-20 20:13**: 481 jobs, 203 accepted (42 %), 119 fix
     records, 1 615 requests (8.0 per accepted record; 15.8 M input, 1.07 M
     output tokens). Failures: compile-error 219, wrong-output 43, run-error
     7, copy 4, timeout 3, no-sections 1, no-program 1. Since 12:04 283 jobs
     and 125 accepted (44 %) in 8 h 9 min (about 3.9 min per accepted
     record). `quota ... 900`: write 129/532 (yield 41 %, expected 804),
     extend 33/158 (46 %, 206), convert 19/105 (40 %, 119), unit 22/105
     (46 %, 138): every type expected to reach its quota; unit, 0/4 in the
     pilots, yields as well as extend. Per job feature (non-fix): event
     21/80 (26 %) lowest, collections 27/80, linq 32/80, loop 37/80,
     interpolation 49/80 (61 %) highest; no cell is left behind so far.
     Accepted per topic from matrices 3, games 4, text-report 5 to
     containers 26. 697 left, about 46–48 h (end about 2026-12-22
     18:00–20:00).
   - **Progress 2026-12-21 01:45**: 654 jobs, 266 accepted (41 %), 157 fix
     records, 2 207 requests (8.3 per accepted record; 21.7 M input, 1.48 M
     output tokens). Failures: compile-error 298, wrong-output 66, run-error
     11, copy 6, timeout 4, no-sections 2, no-program 1. Since 20:13 173
     jobs and 63 accepted (36 %) in 5 h 33 min (about 5.3 min per accepted
     record, slower; cause not looked into). `quota ... 900`: write 176/532
     (yield 41 %, expected 800), extend 37/158 (38 %, 172), convert 24/105
     (38 %, 113), unit 29/105 (45 %, 136): every type still expected to
     reach its quota. Per job feature (non-fix): event 24/109 (22 %),
     collections 32/109 (29 %), the rest 39–43 %, class 51 %,
     interpolation 58 %. Accepted per topic from matrices 3, games 5,
     text-report 9 to containers 31. **Weak topics**: matrices 3 of 38 jobs
     (8 %; compile-error 28), games 5 of 30 (17 %); with 170 and 161 jobs
     in jobs.edn they would end about 13 and 27. Unleashed topped up the
     topics below 50 at the end; for Oxygene matrices is the first
     candidate for Large 3. 634 left, about 47–56 h (end about 2026-12-23
     01:00–10:00).
   - **Oxygene against Unleashed (user's question "devstral は Unleashed
     より Oxygene が得意？", 2026-12-21; at 707 Oxygene jobs)**: non-fix
     jobs accepted, by `generator.repair_attempts` of the accepted record:

     | | Unleashed stage 2 (with top-up) | Oxygene stage 2 (so far) |
     |---|---|---|
     | accepted | 969/2 912 (33 %) | 291/707 (41 %) |
     | without repair | 8 % of jobs | 8 % |
     | after 1 repair | 8 % | 13 % |
     | after 2 repairs | 10 % | 10 % |
     | after 3 repairs | 7 % | 9 % |
     | requests per accepted | 10.5 (10 135/969) | 8.3 (01:45) |

     The first attempt succeeds equally often; the difference comes from
     the repairs, above all the first. By type Unleashed had write 42 %,
     convert and unit about 20 %; Oxygene has 38–45 % for every type.
     Possible causes, none tested: Elements' compiler messages often name
     the fix (`-> expected but => found`); 10 repair hints against 5; the
     actual output in wrong-output repairs; the few-shot examples by
     Large 3. The checks differ (no leak check and rawpaco for Oxygene,
     but Unleashed lost only 55 to leak and none to rawpaco), and the
     builder's rejects for Oxygene are not known yet. The pilots pointed
     the other way (Unleashed stage 1 static 40 %, Oxygene 30–35 %; 20
     jobs each). Telling the causes apart needs a run without the hints,
     for example.
   - **Progress 2026-12-21 08:43**: 882 jobs, 364 accepted (41 %), 213 fix
     records, 2 964 requests (8.1 per accepted record; 29.1 M input, 2.0 M
     output tokens). Failures: compile-error 402, wrong-output 84, run-error
     16, copy 6, timeout 6, no-sections 3, no-program 1. Since 01:45 228
     jobs and 98 accepted (43 %) in 6 h 57 min (about 4.3 min per accepted
     record, back from the night's 5.3). `quota ... 900`: write 240/532
     (yield 42 %, expected 815), extend 52/158 (39 %, 177), convert 32/105
     (36 %, 109, little margin), unit 40/105 (45 %, 136). Per job feature
     (non-fix): event 33/147 (22 %), collections 45/147 (30 %), the rest
     40–42 %, class 51 %, interpolation 59 %. Accepted per topic from
     matrices 5, games 6, dates 11 (3 at 12:04), text-report 12 to
     containers 37. Still weak: matrices 5 of 56 jobs (9 %), games 6 of 44
     (14 %), about 15 and 22 at the end. 536 left, about 38–39 h (end about
     2026-12-22 22:00–24:00).
   - **Progress 2026-12-21 23:13**: 1 329 jobs, 516 accepted (39 %), 294 fix
     records, 4 500 requests (8.7 per accepted record; 44.3 M input, 3.1 M
     output tokens). Failures: compile-error 623, wrong-output 138,
     run-error 26, copy 9, timeout 9, no-sections 6, no-program 2. Since
     08:43 447 jobs and 152 accepted (34 %) in 14 h 30 min (about 5.7 min
     per accepted record): the job rate is unchanged (about 31 an hour),
     the yield fell. Non-fix yield per 150 jobs: 41, 42, 41, 37, 43, 39,
     35, 34, 34 %; the fall from about job 900 on is not looked into (the
     job order is a guess, not checked). `quota ... 900`: write 335/532
     (yield 39 %, expected 753), extend 75/158 (38 %, 170, least margin),
     convert 51/105 (39 %, 116), unit 55/105 (42 %, 125). Per job feature
     (non-fix): event 47/221 (21 %), collections 66/221 (29 %), linq
     82/222 (36 %), class 46 %, interpolation 53 %; every feature a little
     lower than at 08:43. Accepted per topic from matrices 7, games 15,
     dates, simulation, text-report 18 to containers 48. matrices 7 of 78
     jobs (9 %, about 15 at the end), games 15 of 75 (20 %, recovering).
     `qwen-pascal-lora.service` inactive. 384 left, about 31–37 h (end
     about 2026-12-23 06:00–12:00).
   - **Moved to its own systemd unit (user: "別unitに移して", 2026-12-21
     23:17; Claude, local)**: the run was in the Claude desktop app's
     scope (`app-com.anthropic.Claude-91876.scope`, KillMode
     control-group), so an app update could stop it. bb PID 1513649 was
     stopped with TERM at 23:17 (raw.jsonl 1 627 lines and log.jsonl
     valid; output before: `work/oxy-stage2-run-1.out`); 23:18 restarted
     in the same OUT as `systemd-run --user --unit=oxy-stage2` (the same
     `work/oxy-stage2-run.sh`, the run's PATH from
     `work/oxy-stage2-path.txt`, output appended to
     `work/oxy-stage2-run-2.out`). The job in flight, 01332, was redone
     and accepted. Check with `systemctl --user status oxy-stage2`; stop
     with `systemctl --user stop oxy-stage2` (or the bb PID it shows).
     The user restarted the desktop app; the unit ran on.
   - **Progress 2026-12-22 03:57**: 1 499 jobs, 586 accepted (39 %), 329
     fix records; since 23:13 170 jobs and 70 accepted (41 %, about 4.1 min
     per accepted record): the yield per 150 jobs came back (1351–1499:
     41 %). write 379/532, extend 85/158, convert 60/105, unit 62/105, all
     expected to fill; containers 53 and objects 53 near the topic cap;
     matrices 8 of 84 jobs (10 %), games 19 of 87 (22 %).
   - **Ollama broke, 762 jobs used up (found 2026-12-22 05:37)**: from
     04:22:05 (the second request of `oxygene-01515`) Ollama answered every
     long request with HTTP 500 `{"error":"prediction aborted, token
     repeat limit reached"}` after about 1.4 s (764 times in its journal
     until 05:37). gen.bb records that reply as the job outcome
     `model-abort` (decision of stage 2) and goes on, so jobs 01515–02276
     (762) ended `model-abort` in a few seconds each; accepted rose only
     from 586 to 591. A short request ("Say hello") was answered normally;
     the cause is not known (the journal shows the slot reusing the cached
     prompt prefix; a broken cache is a guess). raw.jsonl (2 608 lines)
     and log.jsonl stayed valid. Claude stopped the unit at 05:37.
     **Restart (user: "unloadして再開")**: devstral unloaded through the API
     (`keep_alive` 0); a test request of 1 726 prompt tokens ended
     normally; the unit started again at 05:41 in the same OUT (output
     before: `work/oxy-stage2-run-2a.out`). A watchdog unit
     `oxy-stage2-watchdog` (`work/oxy-stage2-watchdog.sh`, output
     `work/oxy-stage2-watchdog.out`) stops `oxy-stage2` when 5 job results
     in a row are `model-abort` and ends with it. By 05:49 4 jobs
     (compile-error, from real replies), no 500 since 05:41.
     **Open, for the user**: (1) the 762 jobs: 724 unrun jobs (write 469,
     extend 111, convert 74, unit 74) are not enough at about 39 % (extend
     needs about 190 for its 73); remove the `model-abort` lines from
     raw.jsonl to run them again, or `plan-more`. (2) **gen.bb defect**
     (fixed 2026-12-24, below): a run never stops on `model-abort`, however
     many in a row; a broken Ollama uses up every job (for example stop
     with exit 4 after N in a row). (3) the cause of the Ollama failure.
   - **Progress 2026-12-22 08:51**: 626 accepted, 352 fix records; since the
     restart at 05:41 107 jobs and 35 accepted (33 %, about 5.4 min per
     accepted record), no Ollama 500, the watchdog never fired. Without the
     762 aborts the yield is 626/1 621 (39 %). write 410/532, extend
     90/158, convert 61/105, unit 65/105: with the 617 unrun jobs extend,
     convert and unit would end about 67 short. containers 59 (cap 60),
     matrices 8, games 19.
   - **The 762 jobs run again (user: "方法 1", 2026-12-22 08:53)**: the unit
     was stopped at 08:53 (two jobs in flight); raw.jsonl before:
     `work/oxy-stage2-raw-before-abort-removal.jsonl` (2 736 lines; log.jsonl
     likewise `...-log-...`, output before `work/oxy-stage2-run-2b.out`).
     The 762 lines with `"verify":"model-abort"` (jobs 01515–02276; no
     other line had their job ids, no fix record) were moved to
     `work/oxy-stage2-raw-removed.jsonl`; the other 1 974 lines kept byte
     for byte (checked: both parts together sorted equal the file before).
     log.jsonl was not changed, so `stats` still counts the abort requests.
     `stats` then: 1 622 jobs, 626 accepted (39 %), no model-abort.
     `quota ... 900`: write 410/532 (expected 756), extend 90/158 (168),
     convert 61/105 (113), unit 65/105 (120): every type expected to fill
     again. The unit and the watchdog started again at 08:54; the run
     hands out 01515 on first (01515 and 01516 accepted by 08:58). 274 left,
     about 20–25 h (end about 2026-12-23 05:00–10:00).
   - **Progress 2026-12-22 20:39**: 2 026 jobs, 788 accepted (39 %), 448 fix
     records; since the restart at 08:54 404 jobs and 162 accepted (40 %,
     about 14 an hour), no Ollama 500, the watchdog never fired; the rerun
     has reached about 01960. By type (accepted, queued jobs that can still
     count, expected): write 521/532 (515, 725), extend 119/158 (114, 164),
     convert 76/105 (80, 106), unit 72/105 (74, **98: about 7 short**, yield
     down to 35 %, not looked into). Topics at the cap of 60: containers,
     generics, objects; functional 58, errors 56 (a capped topic gets no more
     jobs, so convert and unit may end lower). Few: matrices 12 (of 121 jobs),
     games 23 (of 107), dates 30. Features: event 20 %, collections 30 %,
     linq 34 %. Once write is full its jobs are passed over, so at most about
     300 jobs are left: end about 2026-12-23 04:00–06:00. What is then still
     open (mainly unit): `plan-more` with devstral or Mistral Large 3, the
     user's decision.
   - **Progress 2026-12-22 23:17**: 2 113 jobs, 824 accepted (39 %), 464 fix
     records; since 20:39 87 jobs and 36 accepted (41 %, about 14 an hour),
     no Ollama 500. **write is full** (533/532; one over because two jobs run
     at a time). Accepted, queued jobs that can still count, expected: extend
     130/158 (85, 163), convert 85/105 (54, 106), unit 76/105 (54, **95:
     about 10 short**). At most 193 jobs left, end about 2026-12-23 05:00,
     about 890 of 900 in all. Topics at the cap: containers, functional,
     generics, objects; errors 58, floating and records 56 (convert may end a
     few short too). Few: matrices 12 (of 126 jobs), games 24 (of 113), dates
     31 (of 129).
   - **Progress 2026-12-23 02:52**: 2 213 jobs, 856 accepted (39 %), 474 fix
     records; since 23:17 100 jobs and 32 accepted (32 %, about 9 an hour;
     slower, cause not looked into), no Ollama 500. write full (533/532).
     Accepted, queued jobs that can still count, expected: extend 144/158
     (29, 155), convert 95/105 (20, 103), unit 84/105 (22, 92): about 18
     short in all, mostly unit. At most 71 jobs left, end about 05:00–05:30.
     Topics at the cap: containers, errors, functional, generics, objects,
     records. Few: matrices 12 (of 130 jobs), games 25 (of 121), dates 32 (of
     137). Jobs added for the rest can only use the topics below the cap,
     many of them weak with devstral. Open (user's decision, after the run
     has ended): Mistral Large 3 on Bedrock (suggested) or more devstral jobs.
   - **The rest stays with devstral (user: "devstral で続ける", 2026-12-23)**:
     not handed to Mistral Large 3. At 03:08, with the run going on, 128 jobs
     were appended to jobs.edn (03001–03128; before:
     `work/oxy-stage2-jobs-3000.edn`, its 3 000 jobs unchanged):
     `plan-more oxygene=80 ... 3 unit - T`, `oxygene=24 ... 4 extend - T`,
     `oxygene=24 ... 5 convert - T`, T = parsing, algorithms, games, numbers,
     text-report, simulation, geometry, state. Left out: dates (unit 0/15)
     and matrices (3/21), and the topics at or near the cap; matrices will
     stay at about 12. More jobs than needed; a full type gets no more.
     The running bb read jobs.edn at its start and does not see them: the
     unit `oxy-stage2-followon` (`work/oxy-stage2-followon.sh`, output
     `.out`) waits for `oxy-stage2` to end and, only after a normal end (last
     output line `exit 0 ...`), starts it and the watchdog again. After a
     stop by hand or by the watchdog, or a failure, it starts nothing: start
     both by hand then. The follow-on start itself is not yet seen working.
     03:48: 2 244 jobs, 870 accepted (39 %), 475 fix records; extend 149/158,
     convert 100/105, unit 88/105; every type expected to fill, end about
     06:30–09:00.
   - **Progress 2026-12-23 05:58**: the first 3 000 jobs ended normally at
     05:01:32 with 882 accepted (extend 154/158, convert 103/105, unit
     92/105); `oxy-stage2-followon` started the run and the watchdog again
     at 05:01:57, so the automatic start works. Now 2 309 jobs, 890 accepted
     (39 %), 478 fix records, no Ollama 500. Of the added jobs 29 done (all
     unit), 8 accepted (28 %; expected 31 %). write 533/532, extend 154/158,
     convert 103/105, unit 100/105: 11 left, enough jobs for each, end about
     07:00–08:00. Topics at the cap: containers, errors, floating,
     functional, generics, objects, records; few: matrices 12, games 28,
     dates 35 (this imbalance will stay).
   - **Stage 2 ended 2026-12-23 07:02** (exit 0; about 73 h after the start):
     2 339 jobs, 901 accepted (39 %; Unleashed 33 %), 482 fix records, 8 668
     requests in log.jsonl (those of the 762 aborts included), 77.7 M input,
     5.4 M output tokens. write 533/532, extend 158/158, convert 105/105,
     unit 105/105. Failures: compile-error 1 122, wrong-output 234,
     run-error 42, copy 19, timeout 11, no-sections 6, no-program 4. Of the
     128 added jobs 59 were used, 19 accepted. All by devstral. Per topic:
     matrices 12, games 29, dates 35, simulation 42, text-report 43, parsing
     44, the other twelve 53–60. Features: event 20 %, collections 30 %,
     linq 34 % lowest, interpolation 53 % highest.
   - **Top-up of the topics below 50, without matrices (user: "matrices 以外
     を足す", 2026-12-23)**: 57 short (games 21, dates 15, simulation 8,
     text-report 7, parsing 6). As for Unleashed: `work/oxy-stage2-topup.sh`,
     TARGET 1000 only to open the task-type quotas, `GEN_TOPIC_SLACK=0.899`
     for a topic cap of 50. Before: the 35 unrun matrices jobs (yield 9 %)
     taken out of jobs.edn, as the cap alone would have let them run
     (`work/oxy-stage2-jobs-3128.edn` has them; raw.jsonl before:
     `work/oxy-stage2-raw-before-topup.jsonl`); `plan-more oxygene=68 ... 6
     <types> - games` and `oxygene=34 ... 7 <types> - dates` (03129–03230;
     types 10 write, 3 extend, 2 convert, 2 unit in turn). Started 08:48 as
     unit `oxy-stage2` with the watchdog, output appended to
     `work/oxy-stage2-run-2.out`. At most about 958 accepted; matrices stays
     at 12. 10:51: 62 jobs, 19 accepted (31 %), 920 in all, 497 fix records;
     parsing has 50, games 30, dates 40, simulation 46, text-report 46; end
     about 15:30–18:00. Then: the data set as in 7 (fix records cut to 15 %).
   - **Progress 2026-12-23 12:30** (top-up): 110 top-up jobs, 32 accepted
     (29 %); 2 449 jobs and 933 accepted in all, 507 fix records, no Ollama
     500 since the start. Parsing and text-report have 50, simulation 49,
     dates 45, games 31. Games is the slow one: 2 of 26 top-up jobs
     accepted (compile-error 12, wrong-output 10, run-error 1, timeout 1),
     about 87 jobs left, so it probably ends below 50 (about 38 at this
     yield, about 48 at 20 %). Expected: end about 16:00, 945–955 accepted
     in all.
   - **Top-up ended 2026-12-23 17:00** (exit 0, 8 h 12 min, no Ollama 500):
     216 jobs, 55 accepted (25 %). **Oxygene in all: 2 555 jobs, 956
     accepted (37 %)**, 523 fix records; write 582, extend 161, convert 107,
     unit 106. Per topic: matrices 12, games 48 (19 of 113 top-up jobs,
     17 %; no games job left), dates, simulation, text-report and parsing
     50, the other twelve 53–60. Failures: compile-error 1 244, wrong-output
     266, run-error 48, copy 19, timeout 12, no-sections 6, no-program 4.
     Units `oxy-stage2` and `oxy-stage2-watchdog` have ended, the GPU is
     free. Next, not started: the data set as in 7 (fix records cut to
     15 %).
   - **Games filled up to 50, ended 2026-12-23 18:22** (user's decision;
     exit 0, 28 min, no Ollama 500): `plan-more oxygene=34 ... 8 <types> -
     games` (03231–03264, types as above; before:
     `work/oxy-stage2-jobs-3230.edn`,
     `work/oxy-stage2-raw-before-games.jsonl`), same script and units. 10
     jobs run, 2 accepted, 8 compile-error; the other 24 not needed.
     **Oxygene final: 2 565 jobs, 958 accepted (37 %)**, 524 fix records;
     write 584, extend 161, convert 107, unit 106; matrices 12, the other
     17 topics 50–60. Both units have ended. Next, not started: the data
     set as in 7.
   - **Matrices filled up to 50 with Mistral Large 3, ended 2026-12-23
     19:24** (user's decision, for matrices only; replaces "Large 3 not
     used" above; exit 0, 21 min): `plan-more oxygene=120 ... 9 <types> -
     matrices` (03265–03384), `work/oxy-stage2-large3.sh`
     (`GEN_MODEL=mistral.mistral-large-3-675b-instruct`, 3 workers, TARGET
     1100 with `GEN_TOPIC_SLACK=0.818` = topic cap 50), unit
     `oxy-stage2-large3`, output `work/oxy-stage2-large3.out`; before:
     `work/oxy-stage2-jobs-3264.edn`,
     `work/oxy-stage2-raw-before-large3.jsonl`. All 120 jobs run, 38
     accepted (32 %; devstral on matrices 12 of 135, 9 %): write 27, extend
     4, convert 5, unit 2; 23 fix records. Failures: compile-error 63,
     wrong-output 15, run-error 2, timeout 1, no-sections 1. 435 calls,
     about $2.8 at $0.0065 a call (estimate, bill not checked).
     **Oxygene final: 2 685 jobs, 996 accepted (37 %)**, devstral 958 and
     Large 3 38; 547 fix records (devstral 524, Large 3 23); write 611,
     extend 165, convert 112, unit 108; all 18 topics 50–60. For the card:
     38 of the 50 matrices records are Large 3's. Next, not started: the
     data set as in 7.
   - **Data set built, 2026-12-23 20:13** (as in 7; files in
     `work/mistral-dataset-v1-oxygene/`, not in git): 6 accepted records
     left out with their fix records because their output changes
     (`exclude-flaky.tsv`: 00204, 00520, 01836, 02628, 03180 unseeded
     random numbers, 02558 today's date); 990 non-fix and 175 of 544 fix
     records (15 %), input 1 165. `clean-features` on them: 0 changed. A
     first re-verification in 8 parallel shards (`shards.sh`) gave one
     run-error, 02237; alone it passed 4 of 4 and it passed the build, so it
     stays (cause not shown). `qlora_dataset`, seed 1, 35 min, exit 0:
     **1 109 records (train 1 053, valid 56)**, 56 rejected, all
     near-duplicate. Train/valid: write 530/28, fix 165/9, extend 153/8,
     convert 105/6, unit 100/5. devstral 1 060, Large 3 49 (all matrices, 11
     of them fix); English 985, Japanese 124; topics without fix 46–58.
     In `data/mistral/dataset-v1-oxygene/` with `card.md`; `family.edn`:
     `:data-sets` and the card note on Large 3. `check-family`: 0 hits;
     `tests/gen/run.sh`: all pass, GEN-LINT-013 skipped. Not done: the
     tokenizer check (tch-fpc, before training); the check against the
     Unleashed config: below.
     Hugging Face folder `work/hf/pascal-dialects-sft-mistral-v1/`: config
     `oxygene` (`data/oxygene/`) and README for both dialects. **Published
     2026-12-24 by the user** (`main` = `4100ffe`): all 7 files downloaded
     again are identical to the folder; Hugging Face lists both configs.
   - **gen.bb stops on repeated model aborts (2026-12-24, user: "直して")**:
     closes the defect of 2026-12-22 above. `GEN_ABORT_MAX` jobs in a row
     (default 5, over all workers; 0: no limit) ending `model-abort` stop
     the run with exit 4 and a message; those jobs are not written to
     raw.jsonl, so a rerun does them again (their attempts stay in
     log.jsonl). A shorter row is recorded as before, but its lines are
     written only when another job ends otherwise or the run ends. 5: outside
     the outage neither stage 2 run had any abort. GEN-ABORT-004–012, seen
     failing first; `tests/gen/run.sh` all pass, GEN-LINT-013 skipped. Only
     tested with a fake Ollama. The watchdog script is no longer needed. gen.bb
     does not unload the model or restart by itself.
   - **Oxygene against Unleashed: no duplicates (2026-12-24)**: all pairs
     of `dataset-v1-oxygene` (1 109) and `dataset-v1` (1 111), train and
     valid, by the builder's own measure (`DatasetFilter`, 5-gram Jaccard,
     limit 0.5): answers 0 pairs (highest below 0.3), prompts 0 pairs
     (highest 0.351, oxygene-00047 and unleashed-00413, a generic stack);
     no equal source, prompt or id. 96 pairs have the same output, 3 of them
     longer than 25 characters, all train. The two configs can be mixed in
     training. Check of the tool: within Oxygene it finds only fix records
     with non-fix ones. Not covered: the same idea in other words, the sets
     in `data/qwen/`. Program and output: `work/cross-dup/` (not in git).
   - **objfpc: pilots with devstral (2026-12-24, user: "試行を始める",
     "入れて試行 2")**: `objfpc-pilot`, the 20 jobs of the pilot of
     2026-12-10 (then 9/20) again, no objfpc hints: 7/20 accepted, 9.7
     calls and about 4.8 min per accepted record; compile-error 8,
     wrong-output 3, run-error 1, copy 1 (same job as a few-shot example).
     Then **15 objfpc repair hints in `data/mistral/family.edn`**, taken
     from the errors of both pilots, each wrong and corrected form checked
     with FPC 3.2.2 (GEN-OBJ-001–003; GEN-OXY-006 now expects 15 for
     objfpc). `objfpc-pilot2`, the same 20 jobs and 20 new ones: 22/40, same
     jobs 13/20 (the hints come from them, so this looks too good), **new
     jobs 9/20**, the limit set beforehand for going on; about 3.1 min per
     accepted record over all, about 4 over the new ones; 12 of the 25 jobs
     that got a hint were accepted. No hint yet for `overloaded identifier
     "TBox" isn't a function` (last error of 3 of the 12 compile-error
     jobs). Pilot records are not part of the data set.
   - **objfpc stage 2 started 2026-12-24 04:05 (user: "本番に進む")**: run
     `data/mistral/runs/obj-stage2`, 2 580 jobs: `plan objfpc=2400 ... 5`,
     then `plan-more objfpc=180 ... 6 unit,convert,extend` (the types that
     ran short for Oxygene): write 1 560, extend 420, convert 300, unit 300.
     TARGET 900, devstral, two workers, rawpaco gate on
     (`work/obj-stage2-run.sh`), systemd user unit `obj-stage2`, output
     `work/obj-stage2-run.out`; no watchdog, gen.bb stops by itself after 5
     model aborts. Stop: `systemctl --user stop obj-stage2`; the same script
     continues it. 12 jobs equal a few-shot example's job in type, topic and
     features (the copy gate rejects a copy). 07:00: 114 jobs, 54 accepted
     (47 %), 23 fix records; end expected 2026-12-26, early morning to
     evening. Then: topics below 50, data set, `:card-notes` for the objfpc
     hints.
   - **Progress 2026-12-24 19:07 (objfpc stage 2)**: 583 jobs, 277 accepted
     (48 %), 114 fix records, no Ollama 500; about 39 jobs and 19 accepted
     an hour, 3.2 min per accepted record, steady since the start. write
     180/532 (47 %), extend 41/158 (47 %), convert 33/105 (57 %), unit
     23/105 (40 %, expected 119, the smallest margin): all four expected to
     fill. Rejected: compile-error 204, wrong-output 62, run-error 14,
     timeout 10, leak 8, copy 6, no-program 1, no-sections 1. Topics from
     containers 8 (8/26) to records 24; matrices 19/40, not weak here as for
     Oxygene. Features: generic lowest (26 %), inheritance highest (64 %).
     End expected 2026-12-26, about 05:00 at this pace, up to the evening if
     the last jobs are slower.
   - **objfpc stage 2: two stops (2026-12-24 / 25)**: (1) 22:14–01:24
     stopped at the user's request (GPU needed), at 704 jobs, 332 accepted.
     (2) **2026-12-25 06:40:38 the run ended with exit 4** ("ollama failed:
     ... header parser received no bytes"): `unattended-upgrade` had updated
     libc6 at 06:40:28, and the services using it were restarted, Ollama
     among them (most likely by `needrestart`, which is installed). No GPU
     or memory error in the journal; not the failure of 2026-12-22. At that
     point 901 jobs, 439 accepted (49 %), 170 fix records: write 273/532,
     extend 71/158, convert 56/105, unit 39/105, all expected to fill.
     Restarted 11:19 (user: "再開する") with the same script; the jobs in
     flight are done again, no record lost. End expected 2026-12-26, about
     10:00 to 20:00. To keep it from happening again (needs sudo, the user's
     to run; not in place at 11:19): `$nrconf{override_rc}{qr(^ollama)} = 0;`
     in `/etc/needrestart/conf.d/50_ollama.conf`; remove it after the runs.
   - **Progress 2026-12-25 18:37 (objfpc stage 2)**: 1 187 jobs, 580
     accepted (49 %), 230 fix records, no Ollama 500 since the restart at
     11:19. Since then 286 jobs, 141 accepted: about 39 jobs and 19
     accepted an hour, as before. write 368/532 (48 %), extend 91/158
     (51 %), convert 72/105 (61 %), unit 49/105 (42 %, expected 125): all
     expected to fill. Not accepted: compile-error 413, wrong-output 114,
     run-error 33, timeout 18, leak 16, copy 9, no-program 2, no-sections
     2. Topics from games and generics 21, parsing 22, text-report 23,
     containers 24 to records 50; at this rate about ten topics end below
     50 at 900 accepted, so a top-up is likely. End expected 2026-12-26,
     about 11:00 at this pace, 10:00 to 20:00 with a slower end. The
     `needrestart` setting for Ollama was not in place at 18:44.
   - **Progress 2026-12-26 00:02 (objfpc stage 2)**: 1 408 jobs, 690
     accepted (49 %), 274 fix records, no Ollama 500 since 11:19 on
     2026-12-25. Since 18:37: 221 jobs, 110 accepted, about 41 jobs and 20
     accepted an hour. write 440/532 (48 %), extend 111/158 (53 %),
     convert 83/105 (59 %), unit 56/105 (40 %, expected 120): all expected
     to fill. Not accepted: compile-error 484, wrong-output 132, run-error
     40, leak 23, timeout 24, copy 11, no-program 2, no-sections 2. Topics
     from games 22, generics 25, parsing 27 to records 56 (cap 60); about
     ten topics are expected below 50 at 900 accepted. End expected
     2026-12-26, about 10:30 at this pace, 10:00 to 20:00 with a slower
     end.
   - **`needrestart` setting in place (2026-12-25 21:46, by the user)**:
     `/etc/needrestart/conf.d/50_ollama.conf` as given above. Checked:
     syntax OK, the main configuration reads `conf.d/*.conf`, and only
     `ollama.service` is set to "no restart". A reboot of the PC would
     still stop the run. **After the last run the user removes it**:
     `sudo rm /etc/needrestart/conf.d/50_ollama.conf`.
   - **Progress 2026-12-26 04:55 (objfpc stage 2)**: 1 601 jobs, 775
     accepted (48 %), 303 fix records, no Ollama 500. Since 00:02: 193
     jobs, 85 accepted (44 %), about 40 jobs and 17 accepted an hour.
     write 496/532 (48 %), extend 123/158 (51 %), convert 93/105 (58 %),
     unit 63/105 (39 %, expected 112: little margin). Not accepted:
     compile-error 559, wrong-output 154, run-error 44, timeout 26, leak
     24, copy 15, no-program 2, no-sections 2. Topics from games 24,
     generics 26, parsing 29, text-report 32 to records and floating 60
     (the cap). End expected about noon, late afternoon at the latest.
   - **Top-up of the topics below 50 starts by itself (user, 2026-12-26)**:
     the unit `obj-stage2-topup` (`work/obj-stage2-topup.sh`, output
     `work/obj-stage2-topup.out`) waits until `obj-stage2` is inactive and
     the last line of its output is `exit 0 ...`; after a stop or a failure
     it keeps waiting. Then it runs the same `gen.bb run` with TARGET 1100
     (only opens the task-type quotas) and `GEN_TOPIC_SLACK=0.818` = topic
     cap 50. For it 510 jobs were appended to `jobs.edn` (`plan-more`,
     types write,write,extend,convert,unit, seeds 21 to 30; now 3 090
     jobs; copy before: `work/obj-stage2-jobs-before-topup.edn`): games
     120, generics 90, parsing 70, text-report 50, and 30 each for
     algorithms, functional, containers, matrices, state, dates. The
     waiting was tested with a stand-in unit, the planning on a copy.
     Expected need about 105 records, 6 to 7 hours after the run. To free
     the GPU then: `systemctl --user stop obj-stage2-topup`; to go on,
     start the script again as a unit of that name.
   - **objfpc stage 2 main run ended 2026-12-26 13:26** (exit 0): 1 893
     jobs, 894 accepted (47 %); write 532/532, extend 158/158, convert
     105/105, unit 99/105 (no unit job left for it). No Ollama 500 since
     2026-12-25 11:19; the automatic update of 2026-12-26 06:32 did not
     touch Ollama. **The top-up then started by itself at 13:26**
     (`obj-stage2-topup`), as planned.
   - **Progress 2026-12-26 18:50 (top-up)**: 178 top-up jobs, 64 accepted
     (36 %), about 33 jobs an hour; not accepted: compile-error 70,
     wrong-output 22, timeout 11, run-error 5, copy 3, leak 3. In all
     2 071 jobs, 958 accepted, 360 fix records; write 585, extend 160,
     convert 113, unit 100. Filled to 50: algorithms, containers, dates,
     functional, matrices, text-report. Open: generics 37 (90 unrun jobs),
     games 44 (97), parsing 48 (70); 21 records missing. End expected
     about 21:00 to 23:00 the same day.
   - **objfpc generation ended 2026-12-26 21:02** (top-up, exit 0, 7 h 36
     min, no Ollama 500): 243 top-up jobs, 86 accepted. In all 2 136 jobs,
     **980 accepted** (46 %), 370 fix records; write 592, extend 165,
     convert 121, unit 102 (3 below its quota, left so); every topic at 50
     or more (games 51, generics 50, parsing 50). About 57 h of running
     time in 65 h. The `needrestart` file for Ollama can go now if no other
     generation follows (still there at 21:35).
   - **objfpc data set built, 2026-12-26 21:34 (user: "データセットを作る")**
     (as for Oxygene; files in `work/mistral-dataset-v1-objfpc/`, not in
     git): 3 records left out with their fix records because their output
     changes (`exclude-flaky.tsv`: 02064, 02090, 02439, all `Randomize` in
     games; found by reading the sources, and the only ones that failed in
     four more verifications of all 1 350 accepted records). 977 non-fix
     and 172 of 368 fix records (15 %), input 1 149; `clean-features`: 0
     changed. `qlora_dataset`, seed 1, 2 min, exit 0: **1 110 records
     (train 1 054, valid 56)**, 39 rejected, all near-duplicate.
     Train/valid: write 534/28, fix 161/9, extend 151/8, convert 114/6,
     unit 94/5; all by devstral; English 983, Japanese 127; topics without
     fix 45–61. In `data/mistral/dataset-v1-objfpc/` with `card.md`;
     `family.edn`: `:data-sets` and the card note on the 15 hints.
     `check-family`: 0 hits; `tests/gen/run.sh`: all pass, GEN-LINT-013
     skipped.
     **Against the other configs** (`work/cross-dup`, limit 0.5): Oxygene
     no pair. **Unleashed 4 answer pairs**: objfpc-00777/unleashed-01858
     (0.640, bank account), objfpc-01717/unleashed-00598 (0.563),
     objfpc-01460/unleashed-00839 (0.554), objfpc-02240/unleashed-00839
     (0.503, all three stacks); no prompt pair. They stay in the data set,
     but unleashed-00839 is in Unleashed's valid split: **leave
     objfpc-01460 and objfpc-02240 out of train when the two configs are
     mixed** (also for a later config `all`). The sets in `data/qwen/` were
     not compared.
     Hugging Face folder `work/hf/pascal-dialects-sft-mistral-v1/`: config
     `objfpc` (`data/objfpc/`) and README for three dialects. **Published
     2026-12-26 by the user** (`main` = `14ec990`): all 10 files downloaded
     again are identical to the folder; Hugging Face lists the three configs
     with the right row counts. Not done: the tokenizer check (tch-fpc,
     before training).
   - **fpc-delphi started 2026-12-27 (user: "fpc-delphiの試行を始める")**,
     devstral, two workers, rawpaco gate, plan seed 1227.
     Pilot 1 `data/mistral/runs/fpcdelphi-pilot` (20 jobs, no hints): 10/20
     accepted, 6.0 requests per accepted record (objfpc pilot 1: 7/20).
     Pilot 2 `fpcdelphi-pilot2` (40 jobs, 25 hints, user: "入れて試行 2"):
     17/40; the 20 jobs of pilot 1 again 11, the 20 new ones only 6 (the
     yardstick was 9). The hints, made from pilot 1's errors, matched 17 of
     the 44 compile errors of the new jobs; after a hint 21 of 30 retries
     were still compile errors (without one 17 of 25), so no effect of the
     hints is shown yet.
     Hints widened to 50 (user: "入れて試行 3") from the errors of pilot 2
     and of `obj-stage2`; each new one checked with FPC 3.2.2 (wrong form
     gives the message, right form runs). They match 55 of 67 compile errors
     of pilot 2 (part of their source) and 2 236 of 4 394 of `obj-stage2`
     (25 hints: 1 888). Tests GEN-FPD-001 to 004, GEN-OXY-006.
     Pilot 3 `fpcdelphi-pilot3`: 40 new jobs (00041 to 00080), started 07:10,
     output `work/fpcdelphi-pilot3.out`. **The main run starts by itself**
     (user, before sleeping): unit `fpcdelphi-stage2`
     (`work/fpcdelphi-stage2-run.sh`, output
     `work/fpcdelphi-stage2-run.out`) waits for pilot 3 and goes on only
     after a normal end with 18 or more accepted; otherwise nothing starts
     and the user decides. Run `data/mistral/runs/fpcdelphi-stage2`, 2 580
     jobs (`plan fpc-delphi=2400 ... 5`, `plan-more fpc-delphi=180 ... 6
     unit,convert,extend`), TARGET 900; no top-up is set up. The same script
     continues a stopped run. `/etc/needrestart/conf.d/50_ollama.conf` is
     gone again: the user should put it back before the automatic update of
     2026-12-28 06:23 if the main run is on.
     **Pilot 3 ended 08:02 (exit 0): 31/40 accepted**, 15 fix records, 3.5
     requests per accepted record; a hint matched 34 of 52 compile errors,
     and 14 of the 34 retries after a hint were compile errors again. First
     answers accepted without a repair rose too (4 to 8 of 40), so part of
     the gain comes from the jobs, not from the hints.
     **The main run started by itself 2026-12-27 08:02:19.** 16:28: 326
     jobs, **171 accepted** (52 %; 52, 51 and 50 in the first three
     hundreds), 82 fix records, no Ollama 500. Write 117/532, extend 22/158,
     convert 20/105, unit 12/105 (yield 38 %). A hint matched 332 of 580
     compile errors. About 20 accepted an hour: end expected 2026-12-29,
     early morning to noon. At these yields matrices, text-report and games
     would not reach 50 with the planned jobs (under 20 jobs each so far);
     `work/fpcdelphi-topup-need.bb` shows the state per topic.
     `50_ollama.conf` was still missing at 16:29.
     Stopped 16:58 by the user's wish (GPU for a game; 183 accepted of 347
     jobs, model unloaded), started again 21:43 with the same script as the
     same unit. 21:51: 187 accepted of 352 jobs (53 %), no Ollama 500; end
     now expected 2026-12-29, morning to evening. The user put
     `/etc/needrestart/conf.d/50_ollama.conf` back at 21:51 (checked: valid,
     matches `ollama.service`); remove it when all generation is done.
     **Progress 2026-12-28 03:34**: 304 accepted of 569 jobs (53 %), no
     Ollama 500; write 213/532, extend 37/158, convert 33/105, unit 21/105;
     about 21 accepted an hour, end of the main run expected 2026-12-29,
     morning to evening. Weak topics: matrices 9 of 38 jobs, games 10 of
     33, text-report 11 of 34.
   - **fpc-delphi top-up of the topics below 50 starts by itself (user,
     2026-12-28: "補充も予約する")**: unit `fpcdelphi-stage2-topup`
     (`work/fpcdelphi-stage2-topup.sh`, output
     `work/fpcdelphi-stage2-topup.out`), made as `obj-stage2-topup`: it
     waits for `exit 0` of the main run, then TARGET 1100 with topic cap 50.
     520 jobs appended to `jobs.edn` (`plan-more`, seeds 21 to 28, types
     write,write,extend,convert,unit,write,extend; now 3 100; copy before:
     `work/fpcdelphi-stage2-jobs-before-topup.edn`): matrices 150, games
     120, text-report 80, parsing and dates 40 each, records, state and
     generics 30 each. Only 284 of the 520 differ in type, topic and
     features. The waiting was tested with a stand-in unit (running,
     stopped, failed, ended), the planning on a copy. Expected need about 80
     records, about 7 hours. To free the GPU then:
     `systemctl --user stop fpcdelphi-stage2-topup`; to go on, start the
     script again as a unit of that name.
   - **Progress 2026-12-28 13:25 (fpc-delphi main run)**: 547 accepted of
     974 jobs (56 %; the last full hundreds 58, 61, 60, 65), 247 fix
     records, no Ollama 500; the automatic update of 06:23 did not restart
     Ollama. Write 377/532, extend 70/158, convert 55/105, unit 45/105
     (yield 47 %). About 25 accepted an hour: end of the main run expected
     2026-12-29 about 04:00 to 08:00, of the top-up noon to evening. Weak
     topics: text-report 13 of 53 jobs (needs about 151 more, 171 unrun),
     games 16 of 49, matrices 18 of 58.
   - **Rejected jobs analysed 2026-12-28 (read-only, at the user's request)**;
     raw.jsonl keeps the last answer of a rejected job, log.jsonl the
     message and output of every attempt. Scripts `work/reject-analysis*.bb`.
     Rejected / jobs: Unleashed 1 943/2 912, Oxygene 1 689/2 685, objfpc
     1 156/2 136 (not analysed further), fpc-delphi 468/1 068 (running).
     - **Only trailing blanks differ** (the program writes a blank after the
       last item, the expected output has none): Unleashed 36, Oxygene 28,
       objfpc 51, fpc-delphi 32, in all 147 jobs ended as wrong-output.
     - fpc-delphi: `for var` and other inline variables, record values
       `(Name: ...; ...)` in statements, `Create` of records without one,
       comparers (`TComparer`, `IComparer`); 12 dates jobs without any
       output, in the 3 looked at an own `DaysBetween` calls itself.
     - Unleashed: record values in statements (`Name` not found 34), wrong
       forms of `async` and `lock`; answers with `ReadLn(...)`: 3 accepted
       of 139.
     - Oxygene: `new array of array of T[n]` is read as three dimensions
       (about 70, most in matrices and games), commas between parameters
       (79), a misplaced `implementation` (74), `result` as a name (26),
       C# forms (`null`, `this`, `{x:F2}`).
     - Unleashed and Oxygene: comparisons joined by `and`/`or` without
       parentheses.
     **Decided by the user**: (1) the trailing blanks are taken up after the
     generation has ended (top-up included); the fpc-delphi data set is
     built after that. (2) **Data that teach `ReadLn(N)`** are to be
     made ("ReadLn(N)を上手にかけるようになるデータを生成したいです"). This
     replaces the decision written here before (input values in the code),
     which the user withdrew the same day. Design, approved by the user
     ("この案で進める"): `docs/drafts/readln-input_jp.md`: a new topic
     `input`, a record field `stdin`, `main.stdin` fed by the verifier; 50
     accepted per dialect, 20 % with checked input. Nothing is implemented:
     **do not change `data-spec/`, `gen/` or `work/bin/qlora_verify` before
     the top-up has ended** (it uses them from its start on). Until now
     `data-spec/spec.md` forbids standard input; answers with `ReadLn(...)`
     all the same: Unleashed 139 (70 timeout, 62 compile-error, 3
     accepted), objfpc 65 (2 accepted), Oxygene 9 (0), fpc-delphi 6 (1).
     **Progress 2026-12-28 20:24**: 725 of 900 accepted, 1 272 jobs (57 %),
     about 25 accepted per hour, no Ollama 500 since the restart of
     2026-12-27 21:43. write 498/532, extend 98/158, convert 70/105, unit
     59/105. Topics at 50 or more: floating 54, objects 54, numbers 53.
     Weakest: text-report 20/67 jobs, games 22/68, matrices 22/68; at these
     yields the jobs not yet run (157, 179, 230) are enough for 50 each.
     Expected end: main run 2026-12-29 about 03:00-06:00, top-up noon to
     evening.
     **Progress 2026-12-29 05:23**: 895 of 900 accepted, 1 594 jobs (56 %),
     no Ollama 500. write, extend and convert are full, unit 100/105 (45 %);
     about 19 accepted per hour since 20:24. The main run ends about 06:00;
     the top-up then starts by itself. Seven topics are below 50, 83 records
     short: games 25, text-report 28, matrices 33, dates 43, generics 43,
     parsing 46, algorithms 49; about 240 jobs, 7-9 hours, end expected
     2026-12-29 afternoon to evening.
     **Main run and top-up ended 2026-12-29**: main run 05:35 (exit 0, 900
     accepted), top-up 05:35–12:37 (exit 0). 1 795 jobs, **982 accepted
     (55 %)**, 414 fix records: write 597, extend 165, convert 114, unit
     106; all 18 topics at 50 or more. One Ollama 500 in all; the update at
     06:32 did not restart Ollama.
     **Rejects that differ only in blanks** (output and `expected_stdout`
     equal without blanks at line ends and empty lines at the end): with the
     program's own output as the expected one 146 of 166 would pass
     (fpc-delphi 43/51, objfpc 43/51, Unleashed 32/36, Oxygene 28/28, 13 of
     them matrices). User: "やり直させる" (let devstral repair them).
     `gen.bb`: the repair text for `wrong-output` now says that only blanks
     (or carriage returns) differ and quotes the line (wording by Claude);
     new command `redo-blanks OUT NEW` goes on from the last answer of such
     jobs in a new run directory, OUT is only read (GEN-BLANK-001–009).
     Run `data/mistral/runs/fpcdelphi-blanks` 13:55–14:58: **38 of 51
     accepted (75 %)**, left: 7 still blanks, 4 another output, 2 leak;
     text-report only 2 of 9. 1 020 accepted in all. Not done for objfpc
     (51), Unleashed (36) and Oxygene (28): user's call; their data sets are
     published, so the records would need a new version.
     **Data set built (user: "fpc-delphi のデータセット")**, files in
     `work/mistral-dataset-v1-fpcdelphi/` (not in git): 2 records with
     changing output left out (01070, 02033, `Randomize`; four more
     verifications of all 1 434 accepted records). 1 018 non-fix and 180 of
     413 fix records, input 1 198; `clean-features` 0 changed;
     `qlora_dataset`, seed 1: **1 171 records (train 1 114, valid 57)**, 27
     rejected (near-duplicate 23, dialect 2, verify 2: 00116 and 00383 print
     NUL characters). write 568/30, fix 170/7, extend 167/9, convert 110/6,
     unit 99/5; English 1 021, Japanese 150; topics without fix 50–63.
     `check-family` 0 hits. Seen, kept: fpcdelphi-02263 claims an average of
     dice and always prints 0 (the checks cannot find that).
     **Split fixed first (user: "直してから公開")**: a fix record has its
     base record's answer, but the split put the two into train and valid
     independently: 16 of 59 valid records here had their answer in train
     (Unleashed 13 of 56, Oxygene 15, objfpc 21; Qwen v1 71 of 272, v1.2 71 of 255).
     `src/DatasetCli.pas` (`BaseOf`): a fix record goes with its base record
     (same source, else nearest with Jaccard >= 0.5); now 0. UT-DatasetCli-118
     and 119, UT 209/209, lines 100 %, ITa T19 and T30 OK. The published
     sets keep the overlap until their next version; the README of the
     Mistral set says so, the Qwen set's README does not yet. tch-fpc's
     DESIGN 8.16 does not have the new rule.
     **Against the other configs** (limit 0.5): Oxygene no pair, Unleashed 7
     (all in train), objfpc 15; when mixing with objfpc leave
     fpcdelphi-00603, fpcdelphi-00603-fix and objfpc-01206 out of train.
     Hugging Face folder and README (config `fpc-delphi`): **published
     2026-12-29 by the user** (`main` = `bd8f5d2`); all 15 files downloaded
     again are identical to the folder. Next: the `ReadLn` data
     (below).
     Open: the tokenizer check (tch-fpc, before training).
   - **T31, the `ReadLn(N)` data (2026-12-29/30, user: "ReadLn を始める")**:
     design `docs/external-design/T31-external.md`. The verifier gives the
     program the text of `<name>.stdin` beside the source (no file: as
     before); records may have a field `stdin`; `gen/input.bb` and
     **spec-v6** add the topic `input`: devstral also writes `### stdin`,
     each job gets a way to read and a theme; outcome `no-input`. UT
     220/220, lines 100 %, ITa T31 6/6 OK.
     **Pilots (fpc-delphi)**: 1 (2026-12-29 17:03, 10001–10020) 16/20, but
     12 of 20 counted even numbers or summed squares, no `IOResult`, and
     10006 read an extra 0 (`while not Eof do Read(N)`). Themes, checks for
     these and two kinds of checked input added ("直して再試行"). 2 (17:26,
     10021–10040) 10/20 with mixed themes, `IOResult` 0 of 2. Two rules
     added: `ReadLn(N)` drops the rest of its line; `IOResult` is 0 again
     after one call.
     **Main run ("足して本番へ")**: since 2026-12-30 01:10, user unit
     `input-main` (`work/input-main-run.sh`, output `work/input-main.out`;
     started again it goes on where it stopped), runs
     `data/mistral/runs/{fpcdelphi,objfpc,unleashed,oxygene}-input`, in this
     order: fpc-delphi 26 more (24 of the pilots' 26 are kept), the others 20
     jobs first and up to 50 only with 10 or more accepted. 01:49:
     fpc-delphi 22 accepted of 33 jobs. Expected end: morning to noon.
     **Then**: read every accepted program and leave out the wrong ones
     (the checks pass a wrong program whose `expected_stdout` was made to
     fit). Known: leave out fpcdelphi-10006 and 10022 (prints a total of 0
     cents for 50, 25, 75). Then new versions of the data sets. After all
     generation the user removes `/etc/needrestart/conf.d/50_ollama.conf`.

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
