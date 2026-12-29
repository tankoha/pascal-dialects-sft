# ITA results

When a case is run again, do not edit its row; append a new row below (the last row of a case ID counts).

Rows up to 2026-12-13 were copied from tch-fpc `samples/qwen-lora/test-results/` (commit `8d566db`) on 2026-12-14 (DESIGN 8.21 S5), the result rows of the units that moved here; the rows after them were run in this repository.

| Case ID | Result | Defect ID | Date | Notes |
|---|---|---|---|---|
| ITa-T06-013 | NG | BUG-001 | 2026-11-18 | pascal-fpc-objfpc (--dialect objfpc): initial run with `QLORA_FPC` unset → all 9 files `skipped "compiler not found"` (bare name `fpc` cannot resolve; `IsPathUsable` needs an existing file — pinned by UT-qlora_verify-003). Rerun in the oracle-equivalent env `QLORA_FPC=/usr/bin/fpc` (= oracle `FPC_STOCK` default): 6/9 `accepted`, 3 pitfalls `wrong-error` (BUG-001). Evidence: work/ita/pascal-fpc-objfpc.tsv, work/ita/evidence/pascal-fpc-objfpc.default-env.tsv |
| ITa-T06-013 | NG | BUG-001 | 2026-11-18 | pascal-fpc-delphi (--dialect fpc-delphi, same env fix): 6/9 oracle-OK files `accepted`, 3 pitfalls `wrong-error` (BUG-001); references/p04_icomparer_invisible is not in the oracle (compile-error, no constraint) |
| ITa-T06-013 | NG | BUG-001 | 2026-11-18 | pascal-unleashed (--dialect unleashed, `QLORA_FPC_UNLEASHED` default $HOME/unleashed/fpc/bin/fpc): 11/16 `accepted`, 5 pitfalls `wrong-error` (BUG-001) |
| ITa-T06-013 | NG | BUG-001 | 2026-11-18 | pascal-delphi (--dialect delphi, same unleash compiler + delphiunicode modeswitches, fpc-approx): 8/10 `accepted`, 2 pitfalls `wrong-error` (BUG-001) |
| ITa-T06-013 | OK | - | 2026-11-18 | pascal-oxygene (--dialect oxygene, static-only): 6/6 `static-ok` as expected (oracle SKIPs Oxygene: no compiler) |
| ITa-T06-013 | NG | BUG-001 | 2026-11-18 | OVERALL (last row counts): 41 oracle-OK files → 31 `accepted` (AGREE), 13 `wrong-error` (NG, all one root cause: BUG-001, lowercase-mangling of expect-error text in DialectVerify.ExtractExpectErrorText); oxygene 6/6 static-ok; 1 TSV file not in oracle (INFO). Comparison: work/ita/compare.txt (AGREE 37 incl. oxygene / NG 13 / INFO 1). No src/ or tests/ut/ change made by this run — fix awaits main's judgment (UT case first, keep gate ut OK) |
| ITa-T06-001 | NG | BUG-003 | 2026-11-18 | objfpc example, exact output (T06c3 step 3 rerun; QLORA_FPC/QLORA_FPC_UNLEASHED unset, rebuilt binary work/bin/qlora_verify): expected `accepted` → actual `compile-error` "process error: Executable not found: \"<cwd>/fpc\"". Probe with QLORA_FPC=/usr/bin/fpc (absolute): `accepted`, exit=0 → failure is bare-compiler-name resolution at exec, not the sample. Evidence: test-results/evidence/ITa-T06-001/run.log |
| ITa-T06-002 | NG | BUG-003 | 2026-11-18 | expect-no-expected: expected `no-expected` → blocked at compile stage by BUG-003 (same `Executable not found`); probe (work/ita-cases/010/002.pas, absolute compiler) shows `no-expected` when the compiler runs |
| ITa-T06-004 | NG | BUG-003 | 2026-11-18 | expect-error case: expected `accepted` → same bare-name exec failure at compile stage; the expect-error extraction fix itself (BUG-001) is corroborated by ITa-T06-013 (unleashed p01/p03/p05/p06/p07 and delphi p01/p02 now `accepted`) |
| ITa-T06-006 | NG | BUG-003 | 2026-11-18 | fpc-delphi example, exact: expected `accepted` → same bare-name exec failure |
| ITa-T06-007 | OK | - | 2026-11-18 | unleashed example: `accepted`, stdout matches sample_007.expected exactly, exit=0 (default compiler $HOME/unleashed/fpc/bin/fpc) |
| ITa-T06-008 | OK | - | 2026-11-18 | oxygen static-only: `static-ok` as expected (has `namespace interface`) |
| ITa-T06-009 | OK | - | 2026-11-18 | oxygen static-only: `static-reject` as expected (no `namespace`, exit=1 since non-accepted) |
| ITa-T06-010 | NG | BUG-003 | 2026-11-18 | mixed directory, 9 per-file runs: 006 accepted / 007 static-ok / 008 static-reject exactly as expected; 6 lines (001,002,003,004,005,009 objfpc/fpc-delphi) all `compile-error`/`wrong-error` bare-name exec failure (expected: accepted, no-expected, compile-error + detail, accepted, accepted, compiled-but-should-fail). Absolute-compiler probes show 5 of 6 correct (003 detail is the full first error line, containing the expected substring) |
| ITa-T06-011 | NG | BUG-003 | 2026-11-18 | timeout: expected `timeout` detail `1` → actual `compile-error` (bare-name failure prevents reaching the run step). Probe with QLORA_FPC=/usr/bin/fpc --timeout 1: `timeout` detail `1`, exit=1 — exact match, so the timeout mechanism itself works |
| ITa-T06-012 | OK | - | 2026-11-18 | hanging compiler (QLORA_FPC=<sleep-30 script>, absolute path) --timeout 2: `skipped` detail `timeout`, exit=0 — exactly as expected |
| ITa-T06-013 | NG | BUG-003 | 2026-11-18 | 5-skill oracle rerun (fresh binary, QLORA_FPC/QLORA_FPC_UNLEASHED unset) + oracle (`tests/check-examples.sh`: all files OK, oxygene SKIP). Comparison regenerated in work/ita/compare.txt: AGREE 32 / NG 18 / INFO 1. NG = pascal-fpc-objfpc 9/9 + pascal-fpc-delphi 9/9, all the same BUG-003 `Executable not found: "<cwd>/fpc"`; INFO = pascal-fpc-delphi/references/p04_icomparer_invisible (absent from oracle, `compile-error`). pascal-unleashed 16/16 `accepted` (incl. 7 pitfall files — BUG-001 fix confirmed), pascal-delphi 10/10 `accepted` (incl. 3 pitfall files — BUG-001 fix confirmed), pascal-oxygene 6/6 `static-ok`. Exit codes: objfpc 1, fpc-delphi 1, unleashed 0, delphi 0, oxygene 0 |
| ITa-T06-001 | OK | - | 2026-11-18 | T06c4 re-run (BUG-003 修正済みバイナリ, QLORA_FPC/QLORA_FPC_UNLEASHED unset): `sample_001.pas objfpc compiled-run accepted`, exit=0 — expected TSV 完全一致. 裸名 `fpc` が PATH 解決され起動 (以前は `Executable not found "<cwd>/fpc"`). Evidence: test-results/evidence/ITa-T06-001/run.log |
| ITa-T06-002 | OK | - | 2026-11-18 | T06c4 re-run: `sample_002.pas objfpc compiled-run no-expected`, exit=1 — expected TSV 一致 (no-expected で終了コード 1 は設計どおり). Evidence: test-results/evidence/ITa-T06-002/run.log |
| ITa-T06-004 | OK | - | 2026-11-18 | T06c4 re-run (expect-error fixture): `sample_004.pas objfpc compiled-run accepted`, exit=0 — expected TSV (accepted, コンパイルエラーが expect-error と一致) と一致. BUG-001 修正 (大文字小文字) + BUG-003 修正の両方が効いている. Evidence: test-results/evidence/ITa-T06-004/run.log |
| ITa-T06-006 | OK | - | 2026-11-18 | T06c4 re-run (fpc-delphi exact): `sample_006.pas fpc-delphi compiled-run accepted`, exit=0 — expected TSV 一致. Evidence: test-results/evidence/ITa-T06-006/run.log |
| ITa-T06-010 | OK | - | 2026-11-18 | T06c4 re-run (9 per-file runs, facts table の dialect 指定): 9/9 行が expected TSV と一致 (001 accepted / 002 no-expected / 003 compile-error + detail `Identifier not found "nonexistentproc"` / 004 accepted / 005 accepted / 006 accepted (unleashed) / 007 static-ok / 008 static-reject / 009 compiled-but-should-fail). 注: ディレクトリ一括実行では 008.pas が dialect 自動判定で objfpc と落ちる (namespace なし oxygene fixture) — ケース表の 9 per-file 指定実行が正. Evidence: test-results/evidence/ITa-T06-010/run.log |
| ITa-T06-011 | OK | - | 2026-11-18 | T06c4 re-run (`--timeout 1`): `sample_011.pas objfpc compiled-run timeout` detail `1`, exit=1 — expected TSV 完全一致 (タイムアウト機構 + 裸名 fpc 起動の両方確認). Evidence: test-results/evidence/ITa-T06-011/run.log |
| ITa-T06-013 | OK | - | 2026-11-18 | T06c4 re-run (5-skill, QLORA_FPC/QLORA_FPC_UNLEASHED unset, 修正済みバイナリ): objfpc 9/9 `accepted`, fpc-delphi 9/9 `accepted`, unleashed 16/16 `accepted`, delphi 10/10 `accepted`, oxygene 6/6 `static-ok`; exit codes 0/1/0/0/0 (fpc-delphi の 1 = references/p04 IComparer compile-error, 期待どおり). Oracle: 44 OK + 1 SKIP (oxygene), 0 NG. 比較再生成 (work/ita/compare.txt): AGREE 50 / NG 0 / INFO 1 → PASS. BUG-003 確認済み; 旧 BUG-001 の未検証残り 6 pitfall (objfpc p01–p03, fpc-delphi p01–p03) が今回 `accepted` → BUG-001 も全件確認済み. Evidence: test-results/evidence/ITa-T06-013/ (pascal-*.tsv, oracle.txt, compare.txt, run-013.log) |
| ITa-T19-001 | OK | - | 2026-11-25 | 33 raw records: outcome (accepted, or the reject reason up to its colon) against the planted one (count of mismatches): value 0.0E+000, limit 0.0E+000 |
| ITa-T19-002 | OK | - | 2026-11-25 | 5 valid of 16 accepted: the split recomputed per dialect x task type (count of mismatches): value 0.0E+000, limit 0.0E+000 |
| ITa-T19-003 | OK | - | 2026-11-25 | train and valid records: the raw object plus its class, in raw order (count of mismatches): value 0.0E+000, limit 0.0E+000 |
| ITa-T19-004 | OK | - | 2026-11-25 | manifest: one line per accepted record with the MD5 of its output line, its split and class (count of mismatches): value 0.0E+000, limit 0.0E+000 |
| ITa-T19-005 | OK | - | 2026-11-25 | card: totals and reject reasons against rejects.jsonl (count of mismatches): value 0.0E+000, limit 0.0E+000 |
| ITa-T19-006 | OK | - | 2026-11-25 | a second run from another directory: the five output files byte-identical (count of files that differ): value 0.0E+000, limit 0.0E+000 |
| ITa-T20-001 | OK | - | 2026-11-25 | 112 replies: one result line each, in order (model, task, seed, think, dialect) (count of mismatches): value 0, limit 0 |
| ITa-T20-002 | OK | - | 2026-11-25 | every reply's outcome, compiled and passed against qlora_verify on the first block and the recomputed checks; 14 passed (count of mismatches): value 0, limit 0 |
| ITa-T20-003 | OK | - | 2026-11-25 | 14 table rows of the report recomputed from the judgements (count missing): value 0, limit 0 |
| ITa-T20-004 | OK | - | 2026-11-25 | 12 adoption lines recomputed, the sign test included (count missing): value 0, limit 0 |
| ITa-T20-005 | OK | - | 2026-11-25 | a second run from another directory: results.tsv and report.md byte-identical (count of files that differ): value 0, limit 0 |
| ITa-T22-001 | OK | - | 2026-11-25 | 11 Oxygene files: outcome as planted, class compiled-run (count of mismatches): value 0, limit 0 |
| ITa-T22-002 | OK | - | 2026-11-25 | details free of the home directory and the work directory (count of lines): value 0, limit 0 |
| ITa-T22-003 | OK | - | 2026-11-25 | Oxygene work directories left under ~/.cache/qlora-verify by the run (count): value 0, limit 0 |
| ITa-T22-004 | OK | - | 2026-11-25 | seconds per Oxygene file (build and run): value 0.82, limit 5 |
| ITa-T22-005 | OK | - | 2026-11-25 | the T19 ITa with this src/: NG cases (6 OK expected): value 0, limit 0 |
| ITa-T22-006 | OK | - | 2026-11-25 | T19's x-oxygene compiled, run and rejected: reason "verify: wrong-output" (1 if not verify: wrong-output): value 0, limit 0 |
| ITa-T22 (driver) | OK | - | 2026-11-25 | summary.tsv tail: exit codes verify 1 (planted faults, expected), t19 0, check 0; 0 other stderr lines (work/ita/T22/errors-other.txt) |
| ITa-T24-001 | OK | - | 2026-12-10 | without --leak-check: lines differing from the filter before T24 (10 / 10 lines): value 0, limit 0 |
| ITa-T24-002 | OK | - | 2026-12-10 | with --leak-check: 10 files, outcome as planted (count of mismatches): value 0, limit 0 |
| ITa-T24-003 | OK | - | 2026-12-10 | leak lines whose detail is not a positive decimal count: value 0, limit 0 |
| ITa-T24-004 | OK | - | 2026-12-10 | wrong exit codes (expected leakdir 1, leakok 0, plaindir 1; got leakdir 1 leakok 0 plaindir 1): value 0, limit 0 |
| ITa-T24-005 | OK | - | 2026-12-10 | details with report text or a path (count of lines): value 0, limit 0 |
| ITa-T24-006 | OK | - | 2026-12-10 | --help without [--leak-check], or --leak-check twice not accepted (exit 1, 1 expected: the directory has planted faults): value 0, limit 0 |
| ITa-T24-007 | OK | - | 2026-12-10 | the T19 ITa with this src/: NG cases (6 OK expected): value 0, limit 0 |
| ITa-T24-008 | OK | - | 2026-12-10 | the T20 ITa with this src/: NG cases (5 OK expected): value 0, limit 0 |
| ITa-T24 (driver) | OK | - | 2026-12-10 | summary.tsv tail: exit codes: old 1 plaindir 1 leakdir 1 leakok 0 help 0 twice 1 t19 0 t20 0 check 0 (the planted faults give 1, expected); 0 other stderr lines (work/ita/T24/errors-other.txt) |
| ITa-T25-001 | OK | - | 2026-12-13 | precondition: host .NET 10.0.16 above flatpak 10.0.15 (exit 0 expected): value 0, limit 0 |
| ITa-T25-002 | OK | - | 2026-12-13 | the T22 ITa with this src/: NG cases (6 OK of 6): value 0, limit 0 |
| ITa-T25-003 | OK | - | 2026-12-13 | 159 M5 Oxygene answers forced to oxygene: outcomes differing from M5's: value 0, limit 0 |
| ITa-T25-004 | OK | - | 2026-12-13 | without --leak-check: FPC result lines differing from the filter before T25 (9 FPC lines): value 0, limit 0 |
| ITa-T25-005 | OK | - | 2026-12-13 | with --leak-check: the same comparison (9 FPC lines): value 0, limit 0 |
| ITa-T25-006 | OK | - | 2026-12-13 | with --leak-check: 10 files of the T24 ITa, outcome as planted (mismatches): value 0, limit 0 |
| ITa-T25-007 | OK | - | 2026-12-13 | the T20 ITa with this src/: NG cases (5 OK of 5): value 0, limit 0 |
| ITa-T25 (driver) | OK | - | 2026-12-13 | summary.tsv tail: exit codes: t22 0 m5files 0 m5 1 oldplain 1 newplain 1 oldleak 1 newleak 1 t20 0 check 0 (m5 and the planted-fault runs give 1, expected); 0 other stderr lines (work/ita/T25/errors-other.txt) |
| ITa-T19-001 | OK |  | 2026-12-14 | 33 raw records: outcome (accepted, or the reject reason up to its colon) against the planted one (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T19-002 | OK |  | 2026-12-14 | 5 valid of 17 accepted: the split recomputed per dialect x task type (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T19-003 | OK |  | 2026-12-14 | train and valid records: the raw object plus its class, in raw order (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T19-004 | OK |  | 2026-12-14 | manifest: one line per accepted record with the MD5 of its output line, its split and class (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T19-005 | OK |  | 2026-12-14 | card: totals and reject reasons against rejects.jsonl (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T19-006 | OK |  | 2026-12-14 | a second run from another directory: the five output files byte-identical (count of files that differ): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T20-001 | OK |  | 2026-12-14 | 112 replies: one result line each, in order (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T20-002 | OK |  | 2026-12-14 | outcome, compiled, passed against qlora_verify on the first block and the recomputed checks; 14 passed (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T20-003 | OK |  | 2026-12-14 | 14 table rows of the report recomputed from the judgements (count missing): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T20-004 | OK |  | 2026-12-14 | 12 adoption lines recomputed, sign test included (count missing): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T20-005 | OK |  | 2026-12-14 | a second run from another directory: results.tsv and report.md byte-identical (count of files that differ): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T22-001 | OK |  | 2026-12-14 | 11 Oxygene files: outcome as planted, class compiled-run (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T22-002 | OK |  | 2026-12-14 | details free of the home directory and the work directory (count of lines): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T22-003 | OK |  | 2026-12-14 | Oxygene work directories left under ~/.cache/qlora-verify by the run (count): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T22-004 | OK |  | 2026-12-14 | seconds per Oxygene file (build and run): value 0.82, limit 5 (after T28, harness owner's run) |
| ITa-T22-005 | OK |  | 2026-12-14 | the T19 ITa with this src/: NG cases (6 OK expected): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T22-006 | OK |  | 2026-12-14 | T19's x-oxygene compiled, run and rejected: reason "verify: wrong-output" (1 if not verify: wrong-output): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-001 | NG | BUG-012 | 2026-12-14 | without --leak-check: lines differing from the filter before T24 (10 / 10 lines): value 1, limit 0 (after T28, harness owner's run) |
| ITa-T24-002 | OK |  | 2026-12-14 | with --leak-check: 10 files, outcome as planted (count of mismatches): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-003 | OK |  | 2026-12-14 | leak lines whose detail is not a positive decimal count: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-004 | OK |  | 2026-12-14 | wrong exit codes (expected leakdir 1, leakok 0, plaindir 1; got leakdir 1 leakok 0 plaindir 1): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-005 | OK |  | 2026-12-14 | details with report text or a path (count of lines): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-006 | OK |  | 2026-12-14 | --help without [--leak-check], or --leak-check twice not accepted (exit 1, 1 expected: the directory has planted faults): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-007 | OK |  | 2026-12-14 | the T19 ITa with this src/: NG cases (6 OK expected): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T24-008 | OK |  | 2026-12-14 | the T20 ITa with this src/: NG cases (5 OK expected): value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-001 | OK |  | 2026-12-14 | host 10.0.16, flatpak 10.0.15: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-002 | OK |  | 2026-12-14 | 6 OK of 6: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-003 | OK |  | 2026-12-14 | 159 answers; : value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-004 | OK |  | 2026-12-14 | 9 FPC lines: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-005 | OK |  | 2026-12-14 | 9 FPC lines: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-006 | OK |  | 2026-12-14 | 10 files: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T25-007 | OK |  | 2026-12-14 | 5 OK of 5: value 0, limit 0 (after T28, harness owner's run) |
| ITa-T19-001 | OK |  | 2026-12-14 | 33 raw records: outcome (accepted, or the reject reason up to its colon) against the planted one (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T19-002 | OK |  | 2026-12-14 | 5 valid of 17 accepted: the split recomputed per dialect x task type (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T19-003 | OK |  | 2026-12-14 | train and valid records: the raw object plus its class, in raw order (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T19-004 | OK |  | 2026-12-14 | manifest: one line per accepted record with the MD5 of its output line, its split and class (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T19-005 | OK |  | 2026-12-14 | card: totals and reject reasons against rejects.jsonl (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T19-006 | OK |  | 2026-12-14 | a second run from another directory: the five output files byte-identical (count of files that differ): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T20-001 | OK |  | 2026-12-14 | 112 replies: one result line each, in order (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T20-002 | OK |  | 2026-12-14 | outcome, compiled, passed against qlora_verify on the first block and the recomputed checks; 14 passed (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T20-003 | OK |  | 2026-12-14 | 14 table rows of the report recomputed from the judgements (count missing): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T20-004 | OK |  | 2026-12-14 | 12 adoption lines recomputed, sign test included (count missing): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T20-005 | OK |  | 2026-12-14 | a second run from another directory: results.tsv and report.md byte-identical (count of files that differ): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T22-001 | OK |  | 2026-12-14 | 11 Oxygene files: outcome as planted, class compiled-run (count of mismatches): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T22-002 | OK |  | 2026-12-14 | details free of the home directory and the work directory (count of lines): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T22-003 | OK |  | 2026-12-14 | Oxygene work directories left under ~/.cache/qlora-verify by the run (count): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T22-004 | OK |  | 2026-12-14 | seconds per Oxygene file (build and run): value 0.91, limit 5 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T22-005 | OK |  | 2026-12-14 | the T19 ITa with this src/: NG cases (6 OK expected): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T22-006 | OK |  | 2026-12-14 | T19's x-oxygene compiled, run and rejected: reason "verify: wrong-output" (1 if not verify: wrong-output): value 0, limit 0 (work dirs removed, run from /tmp; no /tmp/qlora-* left) |
| ITa-T30-001 | OK | - | 2026-12-15 | flaky (marker, other line on run 2), default: flaky-output 2/100 (flaky-output 2/100 expected): value 0, limit 0 |
| ITa-T30-002 | OK | - | 2026-12-15 | flaky, --repeat 5: flaky-output 2/5 (flaky-output 2/5 expected): value 0, limit 0 |
| ITa-T30-003 | OK | - | 2026-12-15 | stable (two TThread workers), default, --repeat 5 and 1: runs not accepted (count): value 0, limit 0 |
| ITa-T30-004 | OK | - | 2026-12-15 | seq (no marker, other line on run 2): runs not accepted (count; accepted = it ran once): value 0, limit 0 |
| ITa-T30-005 | OK | - | 2026-12-15 | --repeat 1: lines differing from the filter before T30 (13 lines, T30 and T24 files): value 0, limit 0 |
| ITa-T30-006 | OK | - | 2026-12-15 | default on the T24 files: lines differing from the filter before T30 (10 lines): value 0, limit 0 |
| ITa-T30-007 | OK | - | 2026-12-15 | --help with [--repeat N] (exit 0) and --repeat 0, 1001, x refused with the usage line, exit 2 (count of faults): value 0, limit 0 |
| ITa-T30-008 | OK | - | 2026-12-15 | qlora_dataset, default: rejects = "id":"t30-flaky","reason":"verify: flaky-output","detail":"2/100" ; 2 of 3 records accepted (train 2, valid 0) into /home/joerg/claude-work/pascal-dialects-sft/work/ita/T30/ds-def/: value 0, limit 0 |
| ITa-T30-009 | OK | - | 2026-12-15 | qlora_dataset --repeat 1: verify rejects (count; t30-seq is a near-duplicate of t30-flaky once that is accepted: "reason":"near-duplicate: t30-flaky" ); 2 of 3 records accepted (train 2, valid 0) into /home/joerg/claude-work/pascal-dialects-sft/work/ita/T30/ds-rep1/: value 0, limit 0 |
| ITa-T30-010 | OK | - | 2026-12-15 | the 12 v1.2 records, default: flaky-output 5 of 12, other rejects 1; 6 of 12 records accepted (train 6, valid 0) into /home/joerg/claude-work/pascal-dialects-sft/work/ita/T30/ds12/ (reported, not an oracle): value 0, limit 0 |
| ITa-T30-011 | OK | - | 2026-12-15 | the T19 ITa with this src/: NG cases: value 0, limit 0 |
| ITa-T30-012 | OK | - | 2026-12-15 | the T20 ITa with this src/: NG cases: value 0, limit 0 |
| ITa-T30 (driver) | OK | - | 2026-12-15 | summary.tsv tail: exit codes: def 1 rep5 1 rep1 0 old30 0 old24 1 rep1-24 1 def24 1 help 0 bad0 2 bad1001 2 badx 2 ds-def 0 ds-rep1 0 ds12 0 t19 0 t20 0 (the planted faults of the T30/T24 directories give 1, expected); 0 stderr lines (work/ita/T30/errors.txt). Case 010 rejects: 00261 flaky 7/100, 00345 wrong-output (first run), 00568 flaky 4/100, 00868 flaky 93/100, 00076 flaky 39/100, 00784 flaky 42/100 |
| ITa-T19-001 | OK | - | 2026-12-29 | 33 raw records: outcome (accepted, or the reject reason up to its colon) against the planted one (count of mismatches): value 0, limit 0 (after the split change: fix records follow their base record) |
| ITa-T19-002 | OK | - | 2026-12-29 | 5 valid of 17 accepted: the split recomputed per dialect x task type (count of mismatches): value 0, limit 0 (after the split change: fix records follow their base record) |
| ITa-T19-003 | OK | - | 2026-12-29 | train and valid records: the raw object plus its class, in raw order (count of mismatches): value 0, limit 0 (after the split change: fix records follow their base record) |
| ITa-T19-004 | OK | - | 2026-12-29 | manifest: one line per accepted record with the MD5 of its output line, its split and class (count of mismatches): value 0, limit 0 (after the split change: fix records follow their base record) |
| ITa-T19-005 | OK | - | 2026-12-29 | card: totals and reject reasons against rejects.jsonl (count of mismatches): value 0, limit 0 (after the split change: fix records follow their base record) |
| ITa-T19-006 | OK | - | 2026-12-29 | a second run from another directory: the five output files byte-identical (count of files that differ): value 0, limit 0 (after the split change: fix records follow their base record) |
| ITa-T31-001 | OK | - | 2026-12-29 | four programs with input: accepted accepted accepted accepted : value 0, limit 0 |
| ITa-T31-002 | OK | - | 2026-12-29 | without its .stdin file: timeout: value 0, limit 0 |
| ITa-T31-003 | OK | - | 2026-12-29 | T24 and T30 files, lines differing from the filter before T31 (13 lines): value 0, limit 0 |
| ITa-T31-004 | OK | - | 2026-12-29 | qlora_dataset with stdin: 1 of 2 records accepted (train 1, valid 0) into work/ita/T31/ds/: value 0, limit 0 |
| ITa-T31-005 | OK | - | 2026-12-29 | the T19 ITa with this src/: NG cases (6 OK): value 0, limit 0 |
| ITa-T31-006 | OK | - | 2026-12-29 | the T20 ITa with this src/: NG cases (5 OK): value 0, limit 0 |
