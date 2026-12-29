# 進み具合：pascal-dialects-sft-mistral

（[progress.md](progress.md) の日本語訳です。内容が食い違う場合は英語版が正です。）
詳細は [HANDOFF_jp.md](HANDOFF_jp.md)、設計は tch-fpc の `docs/DESIGN_jp.md` 8.20。

## 目標

Qwen の出力を含まない Pascal 方言の SFT データセット：レコードは devstral-small-2、種のプールは
Mistral Large 3。どのレコードもコンパイルして実行し、リークを検査し、rawpaco で静的に確かめる。
5 方言を 1 つずつ。

## 状況

| 項目 | 状況 | メモ |
|---|---|---|
| 設計 | **完了**（2026-12-13） | tch-fpc DESIGN 8.20 |
| Unleashed のヒント | **決定**：既存の 4 つをそのまま使う | 利用者、2026-12-13 |
| 段階 0 の予算 | **承認**：約 $5〜9 | 利用者、2026-12-13 |
| devstral-small-2 のライセンス | **確認済み**：Apache-2.0 | 利用者、2026-12-13 |
| rawpaco の門 | **決定**：段階 0 から不合格の門（MEM-001/003/004/005、DEFENSE-001） | 利用者、2026-12-13 |
| `pascal-dialects-sft` への分割（S1〜S5、T28、T29） | **S1〜S4 完了**（2026-12-14：写してビルド。UT、ITa、M5、v1.2 が tch-fpc と同じ。データセット v1〜v1.2 を `data/qwen/` に、バイト単位で一致。`qwen` と `mistral` の `family.edn`。S4 = T29、`gen.bb` の系統の門、テスト 21 件が通る）。**S5 と T28 完了**（2026-12-14：tch-fpc の `8d566db`、`7b71f28`。ここからトークナイザ照合と `GgufFile`、`GgufQuant`、`QwenTokenizer` が離れた。UT ゲート 190/190、ITa は OK 42 と NG 1（BUG-012））。次は T26、T27。すべて決定済み（利用者、2026-12-13） | tch-fpc DESIGN 8.21 |
| T26 検索による few-shot、`pool` コマンド | **完了**（2026-12-15、Claude が直接書いた。未コミット）：`gen/fewshot.bb`（選び方、プールの項目）、`gen/gen.bb` に `GEN_FEWSHOT_POOL`、`GEN_FEWSHOT_K`（既定 2）、コマンド `pool`、`pick`。`check-family` は `data/<family>/pools/*.jsonl` すべてで出所を引く。テスト GEN-FS-001〜018 の 18 件（アサーション 109）と T29 の 21 件がすべて通る。DESIGN 8.18 に T26 の行がないので、受け入れの基準は `tests/gen/cases/fewshot.cases.md` | tch-fpc DESIGN 8.20 |
| T27 ドライバに rawpaco | **完了**（2026-12-15、Claude が直接書いた。未コミット）：`gen/lint.bb`、`GEN_RAWPACO`、`GEN_RAWPACO_REJECT`（既定 1）、判定 `lint`、レコードの欄 `lint`。`pool` は `lint` のない項目の数を出す。テスト GEN-LINT-001〜015（15 件。013 は実物の rawpaco `7524a15`）と GEN-FS-019 がすべて通る。試行 `pilot-devstral-hint`：受理レコードに門のルールの指摘 3 件、3 件とも heaptrc で確認（誤検知 0）、見逃し 1 件 | tch-fpc DESIGN 8.20 |
| T30 検証器で並行プログラムを繰り返し実行（`--repeat N`、`flaky-output`） | **完了**（2026-12-15、Claude が直接書いた。未コミット）：`DialectVerify`（`IsConcurrentSource`、`ARepeat` 付きの `VerifyFile`、`--repeat`）、`DatasetCli`（`--repeat`、`verify: flaky-output`）。UT ゲート 207/207、行カバレッジ 100 %。ITa-T30 12/12 OK（v1.2 の 12 件を既定で：`flaky-output` 5 件、`wrong-output` 1 件）。ITa ゲート 55/55、OK 54 + NG 1（BUG-012）。v1.2 の 12 件（train 11、valid 1）が実行ごとに違う出力を出したため 2026-12-15 に追加 | 利用者、2026-12-15。tch-fpc DESIGN 8.18、8.21 |
| data-spec の spec-v5 | **完了**（2026-12-15、Claude が直接書いた。未コミット）：README（見出し「Data specification (pascal-dialects-sft)」、spec-v5 の行、`data/mistral/pools/` の few-shot ファイルと検索用プール）、spec.md の 8 節（検索による few-shot、リーク検査、繰り返し実行と `flaky-output`、rawpaco と `lint`）と 2 節の欄 `lint`、spec.md・dialects.md・topics.md の版の見出し。1〜7 節、dialects.md、topics.md はそれ以外変えていない。tests/gen 55 件が通る | tch-fpc DESIGN 8.20 |
| 段階 0：Unleashed の種のプール（Mistral Large 3） | **完了**（2026-12-15。未コミット）：310 ジョブ、受理 144（46 %）、1 025 呼び出し（約 $6.7）。プール `data/mistral/pools/stage0-spec-v5.jsonl` 140 件、機能はすべて 5 件以上（match 9）、話題はすべて 4 件以上、4 種類。check-family 指摘 0。途中で：features の解析を修正（GEN-FS-020〜022）、`family.edn` に `match` の修復ヒント、`plan-more` の FEATURES と TOPICS（GEN-PLAN-001〜005） | HANDOFF の Next 4 |
| 段階 1：Unleashed の試行（devstral、20 ジョブ） | **実行済み**（2026-12-15、判断待ち）：受理 12/20 と fix 3、呼び出し 56 回（受理 1 件あたり 4.7）、rawpaco の指摘 0、flaky-output は試行 1 回・最終 0。**受理 12 件中 3 件が見せた例の写し**（Jaccard 1.000、0.988、0.543）で、別物は 9 件＝基準と同じ。`unleashed-00010-fix` は無関係なプログラムの組（不具合として報告、未修正）。利用者は写しの検査（A）を選んだ：gen.bb に判定 `copy` の門（`gen/copy.bb`、GEN-COPY-001〜007）。段階 1 ではちょうどこの 3 件、段階 0 では 0 件を拾う。未コミット。**門付きで流し直し**（`stage1-copy`）：受理 7/20 と fix 2、呼び出し 71 回（受理 1 件あたり 10.1）、`copy` は 2 ジョブで試行 7 回、修復で直ったのは 0（一般の修復依頼で、devstral は写しを繰り返す）。最終の受理と見せた例の最大は 0.086、rawpaco の指摘 0、flaky-output は試行 1 回・最終 0。原本と無関係な fix レコードは 2 件中 1 件（00013-fix、geometry のジョブに GCD のプログラム）、`stage1` では 3 件中 1 件。7 < 9。その後（利用者：「専用の文面を作る」）写し専用の修復依頼（`copy-repair-text`、GEN-COPY-008/009）。未コミット。**それで流し直し**（`stage1-copy2`）：受理 6/20 と fix 3、呼び出し 71 回（受理 1 件あたり 11.8）。`copy` は 1 ジョブで試行 3 回（00010：1.000、その後 0.597、0.597）、修復で直ったのは 0。最終の受理と見せた例の最大は 0.280、rawpaco の指摘 0、flaky-output 0、原本と無関係な fix レコードは 3 件中 0。3 回とも受理されたのはジョブ 11 と 13 だけ。失敗の分析（2026-12-16）：設定が同じなので 12/7/6 は生成の揺れ、初回は 20 件中 12〜16 件がコンパイルエラー。不具合を修正：ヘッダの上に `{$mode unleashed}` がある unit が main.pas として保存されていた（00020 は 9 回中 9 回）。GEN-BLK-001〜006、未コミット。**修正入りで流し直し**（`stage1-unit`、`bb50277`）：受理 8/20 と fix 5、呼び出し 69 回（受理 1 件あたり 8.6）、`Illegal unit name` は 0（以前は 2〜4）、unit ジョブ 00019 と 00020 はまだ受理されない（leak、wrong-output）。`copy` は 1 ジョブで試行 4 回（00018、毎回 1.000）、修復で直ったのは 0。最終の受理と見せた例の最大は 0.415、rawpaco の指摘 0、flaky-output は試行 2 回・最終 1（00009）、原本と無関係な fix レコードは 5 件中 0。4 回で 9、7、6、8 件、4 回とも受理されたのはジョブ 13 だけ。その後、写しは修復せず落とす（GEN_COPY_REPAIR=1 で修復）、GEN-COPY-010/011、未コミット。**固定の例で試行**（`stage1-static`、プールなし、`pilot-devstral-hint` と同じ固定の Unleashed 3 例、いまの門、`48e4150`）：受理 8/20 と fix 5、呼び出し 67 回（受理 1 件あたり 8.4）、31 分、写し 1 件（00013、固定の例 2 に 0.974）、最終の受理と例の最大は 0.155、rawpaco 0、flaky-output は試行 2 回・最終 0、原本と無関係な fix レコードは 5 件中 0、初回がコンパイルエラー 16 件。ジョブ 02 と 12 が初めて受理。プールの 4 回は 9、7、6、8 件、固定は 8 件 | 基準は 9/20（`pilot-devstral-hint`、leak・lint・flaky の門より前）。HANDOFF Next 5 |
| 段階 2：Unleashed の本番 | **完了**（生成は 2026-12-16 03:39〜12-19 20:50、fix の 15 % への削減は 2026-12-20） | `data/mistral/runs/stage2`、計画 3 000 ジョブに convert/unit の 800 ジョブを追加、text-report/records の 300 ジョブを先頭に（`GEN_PLAN_FIRST`、GEN-PLAN-006〜009、15:40 に再開）、extend の 200 ジョブを末尾に追加（再起動を予約）、2026-12-19 09:53 に 902/900 受理で終了。50 件未満の 9 話題を 50 件まで補充（games/dates に 90 ジョブ、TARGET 1000 と GEN_TOPIC_SLACK 0.899）は 20:50 に終了：受理 969 件、fix レコード 453 件、話題別 50〜61 件、TARGET 900、固定の例。約 60 時間の見込み。fix レコードの検査（GEN_FIX_MIN 0.1）。Ollama の「token repeat limit」打ち切りはジョブの結果 `model-abort`（GEN-ABORT-001〜003） |
| データセット：config `unleashed` | **公開済み**（2026-12-20、利用者。Hugging Face `Tankoha/pascal-dialects-sft-mistral-v1` の `main` = `ede083b`） | `data/mistral/dataset-v1`：1 111 件（train 1 055、valid 56）、spec-v5、seed 1。51 件の features を整理（`gen.bb clean-features`、GEN-FS-023〜026）、出力が変わる 7 件を除外（`exclude-flaky.tsv`）。カードと `work/hf/pascal-dialects-sft-mistral-v1`（README、config `unleashed`）を用意 |
| Oxygene | **生成完了**（2026-12-20 06:04〜2026-12-23 19:24）：devstral、matrices のみ Mistral Large 3（ユーザー、2026-12-23） | 試行 `oxy-pilot` 6/20、`oxy-pilot2` 7/20（実際の出力の修正とヒント 3 つの後、GEN-OXY-001〜006）。本番 `data/mistral/runs/oxy-stage2`、3 000 ジョブ、TARGET 900。devstral だけなら約 125 時間。2026-12-22 03:57：1 499 ジョブ、受理 586（39 %）、write 379/532、extend 85/158、convert 60/105、unit 62/105。**04:22〜05:37 に Ollama が全リクエストに失敗し、762 ジョブ（01515〜02276）が model-abort で終了**（受理 591）。devstral を unload して 05:41 に再開、watchdog の unit 付き（model-abort が 5 件続くと停止）。2026-12-22 08:51：受理 626（abort を除き 39 %）。08:54 から 762 ジョブをやり直し（その行を raw.jsonl から移動、ユーザーの決定）。**段階 2 は 2026-12-23 07:02 に終了：2 339 ジョブ、受理 901（39 %）**、write 533/532、extend 158/158、convert 105/105、unit 105/105、fix レコード 482、すべて devstral（ユーザーの決定）。**50 件未満の話題（matrices を除く）の補充は 18:22 に終了（受理 958）。matrices は Mistral Large 3 で 19:24 に終了：120 ジョブで受理 38、約 $2.8。合計で受理 996（2 685 ジョブ、37 %）**、fix レコード 547、18 話題すべて 50〜60。gen.bb は model-abort が 5 件続くと止まるようになった（`GEN_ABORT_MAX`、2026-12-24、HANDOFF 8）。2026-12-21 23:18 から専用の systemd ユーザー unit `oxy-stage2` で実行（Claude アプリの scope の外）。Unleashed との比較：1 回目に通る割合は同じ（ジョブの 8 %）で、修正が通りやすい（HANDOFF 8） |
| データセット：config `oxygene` | **公開済み**（作成 2026-12-23、公開 2026-12-24、利用者。Hugging Face `Tankoha/pascal-dialects-sft-mistral-v1` の `main` = `4100ffe`） | `data/mistral/dataset-v1-oxygene`：1 109 件（train 1 053、valid 56）、seed 1。devstral 1 060、Mistral Large 3 49（matrices のみ）。出力が変わる 6 件を除外、near-duplicate 56 件を除外。`check-family` は 0 件。config `unleashed` との重複なし（2026-12-24）。トークナイザ照合は未実施（tch-fpc、学習の前）（HANDOFF 8） |
| objfpc | **生成済み**（2026-12-24 04:05 〜 2026-12-26 21:02）：devstral | 試行 `objfpc-pilot` 7/20（ヒントなし）、`objfpc-pilot2` 22/40（ヒント 15 個、新しいジョブは 9/20、GEN-OBJ-001〜003）。本番 `data/mistral/runs/obj-stage2`、2 580 ジョブ＋補充用 510、TARGET 900。本番は 2026-12-26 13:26 に終了：1 893 ジョブ、受理 894（47 %）、write 532/532、extend 158/158、convert 105/105、unit 99/105。50 件未満の話題の補充は 21:02 に終了：合計 2 136 ジョブ、受理 980、全話題が 50 件以上、unit 102（HANDOFF 8） |
| データセット：config `objfpc` | **公開済み**（作成と公開 2026-12-26、公開は利用者。Hugging Face `Tankoha/pascal-dialects-sft-mistral-v1` の `main` = `14ec990`） | `data/mistral/dataset-v1-objfpc`：1 110 件（train 1 054、valid 56）、seed 1、すべて devstral。出力が変わる 3 件を除外、near-duplicate 39 件を除外。`check-family` 0 件。config `oxygene` とは 0 組、`unleashed` とは 4 組（混ぜるときは objfpc-01460 と -02240 を train から外す）。トークナイザ照合は未実施（tch-fpc）（HANDOFF 8） |
| fpc-delphi | **生成済み**（2026-12-27 08:02 〜 2026-12-29 14:58）：devstral | 試行 10/20、17/40、ヒント 50 個で 31/40。本番 `data/mistral/runs/fpcdelphi-stage2`（TARGET 900）と 50 件未満の話題の補充：1 795 ジョブ、受理 982（55 %）、全話題が 50 件以上。空白だけの違いで落ちた 51 件をやり直し（`gen.bb redo-blanks`）、38 件受理、合計 1 020（HANDOFF 8）。`ReadLn` のデータ（話題 `input`、T31、spec-v6）：試行 16/20 と 10/20。4 方言の本番は 2026-12-30 01:10 から、01:49 時点で 33 件中 22 件 |
| データセット：config `fpc-delphi` | **公開済み**（作成と公開 2026-12-29、公開は利用者。Hugging Face `Tankoha/pascal-dialects-sft-mistral-v1` の `main` = `bd8f5d2`） | `data/mistral/dataset-v1-fpc-delphi`：1 171 件（train 1 114、valid 57）、seed 1、すべて devstral。分割で fix レコードが元のレコードと同じ側に入るようにした（公開済みの config には、答えが train にもある valid が 13〜21 件ある）。出力が変わる 2 件を除外。`check-family` 0 件。`oxygene` とは 0 組、`unleashed` とは 7 組、`objfpc` とは 15 組（混ぜるときは fpcdelphi-00603、-00603-fix、objfpc-01206 を train から外す）。トークナイザ照合は未実施（tch-fpc）（HANDOFF 8） |
| Delphi | 未着手 | |

## 覚えておく数字

| 何 | 値 | 出典 |
|---|---|---|
| データセット v1.2 のうち Qwen 製 | 5 055 件中 4 991 件 | v1.2 の `manifest.jsonl` |
| 今ある Mistral Large 3 製の Unleashed | few-shot の例 3 件 + レコード 1 件 | `data/mistral/pools/fewshot-spec-v4.jsonl`、v1.2 |
| Unleashed の合格率、Mistral Large 3、few-shot なし（spec-v3） | 24 % | DESIGN 8.16 |
| Unleashed の合格率、Qwen、few-shot あり（spec-v4） | 35 % | DESIGN 8.16 |
| Unleashed の合格、devstral、few-shot とヒントあり | 9/20 | `pilot-devstral-hint` |
| objfpc での devstral | 合格 1 件あたり 7.3 呼び出し、2 ワーカーで 1 呼び出しあたり実時間約 33 秒 | tch-fpc HANDOFF ローカルセッション17 |
| Mistral Large 3 の費用 | 1 呼び出しあたり約 $0.0065 | Bedrock、11 月の単価 |
| 評価の回答での rawpaco `7524a15` | リーク 16 件中 14 件を検出、合格 786 件で指摘 0 | tch-fpc HANDOFF ローカルセッション19 |
| tree-sitter の ERROR を含む Unleashed の回答 | 67 %（209 件中 141 件） | rawpaco DESIGN 2.8 |
