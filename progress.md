# Progress: pascal-dialects-sft-mistral

Japanese version: [progress_jp.md](progress_jp.md). Details: [HANDOFF.md](HANDOFF.md);
design: tch-fpc `docs/DESIGN.md` 8.20.

## Goal

A Pascal dialects SFT data set with no Qwen output: records by
devstral-small-2, seed pool by Mistral Large 3, every record compiled and run,
leak-checked, and statically checked by rawpaco. Five dialects, one at a time.

## Status

| Item | Status | Notes |
|---|---|---|
| Design | **done** (2026-12-13) | tch-fpc DESIGN 8.20 |
| Hints for Unleashed | **decided**: the four existing hints kept | user, 2026-12-13 |
| Stage-0 budget | **approved**: about $5–9 | user, 2026-12-13 |
| devstral-small-2 licence | **confirmed**: Apache-2.0 | user, 2026-12-13 |
| rawpaco gate | **decided**: rejection gate (MEM-001/003/004/005, DEFENSE-001) from stage 0 | user, 2026-12-13 |
| Split into `pascal-dialects-sft` (S1–S5, T28, T29) | **S1–S4 done** (2026-12-14: copied, builds; UT, ITa, M5 and v1.2 the same as tch-fpc; data sets v1–v1.2 in `data/qwen/`, byte-identical; `family.edn` for `qwen` and `mistral`; S4 = T29, the family guard in `gen.bb`, 21 tests pass); **S5 and T28 done** (2026-12-14: tch-fpc `8d566db`, `7b71f28`; here the tokenizer check and `GgufFile`, `GgufQuant`, `QwenTokenizer` left; UT gate 190/190, ITa 42 OK + 1 NG with BUG-012). Next T26, T27. All decided (user, 2026-12-13) | tch-fpc DESIGN 8.21 |
| T26 retrieval few-shot, `pool` command | **done** (2026-12-15, written by Claude directly; not committed): `gen/fewshot.bb` (selection, pool entries), `GEN_FEWSHOT_POOL`, `GEN_FEWSHOT_K` (default 2), commands `pool` and `pick` in `gen/gen.bb`; `check-family` resolves sources through every `data/<family>/pools/*.jsonl`. Tests GEN-FS-001–018: 18 tests, 109 assertions, and T29's 21, all pass. DESIGN 8.18 has no T26 row: the acceptance oracle is `tests/gen/cases/fewshot.cases.md` | tch-fpc DESIGN 8.20 |
| T27 rawpaco in the driver | **done** (2026-12-15, written by Claude directly; not committed): `gen/lint.bb`, `GEN_RAWPACO`, `GEN_RAWPACO_REJECT` (default 1), outcome `lint`, record field `lint`; `pool` reports entries without `lint`. Tests GEN-LINT-001–015 (15 tests; 013 with the real rawpaco `7524a15`) and GEN-FS-019, all pass. Pilot `pilot-devstral-hint`: 3 gate hits on accepted records, all 3 confirmed by heaptrc, 0 false; 1 leak missed | tch-fpc DESIGN 8.20 |
| T30 repeated runs of concurrent programs in the verifier (`--repeat N`, `flaky-output`) | **done** (2026-12-15, written by Claude directly; not committed): `DialectVerify` (`IsConcurrentSource`, `VerifyFile` with `ARepeat`, `--repeat`), `DatasetCli` (`--repeat`, `verify: flaky-output`); UT gate 207/207, line coverage 100 %; ITa-T30 12/12 OK (the 12 v1.2 records with the default: 5 `flaky-output`, 1 `wrong-output`); ITa gate 55/55, 54 OK + 1 NG (BUG-012). Added 2026-12-15 after 12 v1.2 records (11 train, 1 valid) gave varying output | user, 2026-12-15; tch-fpc DESIGN 8.18, 8.21 |
| data-spec spec-v5 | **done** (2026-12-15, written by Claude directly; not committed): README (heading "Data specification (pascal-dialects-sft)", spec-v5 row, few-shot file and retrieval pool under `data/mistral/pools/`), spec.md section 8 (retrieval few-shot, leak check, repeated runs and `flaky-output`, rawpaco and `lint`) and field `lint` in section 2; version headings of spec.md, dialects.md, topics.md. Sections 1–7, dialects.md and topics.md otherwise unchanged; tests/gen 55 pass | tch-fpc DESIGN 8.20 |
| Stage 0: Unleashed seed pool (Mistral Large 3) | **done** (2026-12-15; not committed): 310 jobs, 144 accepted (46 %), 1 025 calls (about $6.7); pool `data/mistral/pools/stage0-spec-v5.jsonl`, 140 entries, every feature ≥ 5 (match 9), every topic ≥ 4, the four task types; check-family 0 hits. Added on the way: features parsing fixed (GEN-FS-020–022), a `match` repair hint in `family.edn`, `plan-more` FEATURES and TOPICS (GEN-PLAN-001–005) | HANDOFF Next 4 |
| Stage 1: Unleashed pilot (devstral, 20 jobs) | **run** (2026-12-15; decision open): 12/20 accepted + 3 fix, 56 calls (4.7 per accepted), rawpaco 0 hits, flaky-output 1 attempt / 0 final; **3 of 12 answers copy a shown example** (Jaccard 1.000, 0.988, 0.543), so 9 distinct = baseline; `unleashed-00010-fix` pairs unrelated programs (defect reported, not fixed). User chose the copy check (A): gate `copy` in gen.bb (`gen/copy.bb`, GEN-COPY-001–007), hits exactly these 3 on stage 1, 0 on stage 0; not committed. **Rerun with the gate** (`stage1-copy`): 7/20 + 2 fix, 71 calls (10.1 per accepted), `copy` on 7 attempts of 2 jobs and 0 repaired (the general repair request; devstral repeats the copy), final accepted max 0.086 against the shown examples, rawpaco 0 hits, flaky-output 1 attempt / 0 final; unrelated fix records 1 of 2 (00013-fix, a GCD program for a geometry job), 1 of 3 in `stage1`; 7 < 9. Then (user: "専用の文面を作る") a dedicated copy repair request (`copy-repair-text`, GEN-COPY-008/009), not committed. **Rerun with it** (`stage1-copy2`): 6/20 + 3 fix, 71 calls (11.8 per accepted), `copy` on 3 attempts of 1 job (00010: 1.000, then 0.597, 0.597) and 0 repaired, final accepted max 0.280 against the shown examples, rawpaco 0 hits, flaky-output 0, unrelated fix records 0 of 3; only jobs 11 and 13 accepted in all three runs. Failure analysis (2026-12-16): same settings, so 12/7/6 is sampling spread; first attempts compile errors in 12–16 of 20; defect fixed: a unit with `{$mode unleashed}` above its header was saved as main.pas (00020 failed 9 of 9), GEN-BLK-001–006, not committed. **Rerun with the fix** (`stage1-unit`, `bb50277`): 8/20 + 5 fix, 69 calls (8.6 per accepted), `Illegal unit name` 0 (2–4 before), unit jobs 00019 and 00020 still not accepted (leak; wrong-output), `copy` 4 attempts of 1 job (00018, 1.000 each time) and 0 repaired, final accepted max 0.415 against the shown examples, rawpaco 0 hits, flaky-output 2 attempts / 1 final (00009), unrelated fix records 0 of 5; four runs 9, 7, 6, 8 distinct, only job 13 accepted in all four. Then copies are final (no repair; GEN_COPY_REPAIR=1 repairs), GEN-COPY-010/011, not committed. **Static few-shot** (`stage1-static`, no pool, the 3 static Unleashed examples as in `pilot-devstral-hint`, today's gates, `48e4150`): 8/20 + 5 fix, 67 calls (8.4 per accepted), 31 min, 1 copy (00013, 0.974 against static example 2), final accepted max 0.155 against the examples, rawpaco 0, flaky-output 2 attempts / 0 final, unrelated fix records 0 of 5, first attempt a compile error in 16; jobs 02 and 12 accepted for the first time. Pool runs 9, 7, 6, 8 against static 8 | baseline 9/20 (`pilot-devstral-hint`, before the leak, lint and flaky gates); HANDOFF Next 5 |
| Stage 2: Unleashed full run | generation done 2026-12-19 20:50 (started 2026-12-16 03:39); fix cut to 15 % and Next 7 pending | `data/mistral/runs/stage2`, 3 000 jobs planned and 800 convert/unit jobs added, 300 text-report/records jobs put first (`GEN_PLAN_FIRST`, GEN-PLAN-006–009; restarted 15:40), 200 extend jobs appended (restart chained); ended 2026-12-19 09:53 with 902/900 accepted; top-up of the 9 topics below 50 to 50 (90 games/dates jobs, TARGET 1000 with GEN_TOPIC_SLACK 0.899) ended 20:50: 969 accepted, 453 fix records, 50–61 per topic, TARGET 900, static few-shot; about 60 h expected; fix record check (GEN_FIX_MIN 0.1); Ollama's "token repeat limit" abort is the job outcome `model-abort` (GEN-ABORT-001–003) |
| Data set: config `unleashed` | not started | |
| Oxygene, fpc-delphi, Delphi, objfpc | not started | order open (question 1) |

## Numbers to keep in mind

| What | Value | Source |
|---|---|---|
| Qwen share of data set v1.2 | 4 991 of 5 055 records | v1.2 `manifest.jsonl` |
| Mistral Large 3 Unleashed records today | 3 few-shot examples + 1 record | `data/mistral/pools/fewshot-spec-v4.jsonl`, v1.2 |
| Unleashed accepted, Mistral Large 3, no few-shot (spec-v3) | 24 % | DESIGN 8.16 |
| Unleashed accepted, Qwen with few-shot (spec-v4) | 35 % | DESIGN 8.16 |
| Unleashed accepted, devstral with few-shot and hints | 9/20 | `pilot-devstral-hint` |
| devstral on objfpc | 7.3 calls per accepted record, about 33 s wall per call with 2 workers | HANDOFF tch-fpc local session 17 |
| Mistral Large 3 cost | about $0.0065 per call | Bedrock, November prices |
| rawpaco `7524a15` on evaluation answers | 14/16 leaks found, 0/786 hits on accepted | tch-fpc HANDOFF local session 19 |
| Unleashed answers with a tree-sitter ERROR | 67 % (141 of 209) | rawpaco DESIGN 2.8 |
