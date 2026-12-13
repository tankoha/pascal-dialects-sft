# 引き継ぎ：pascal-dialects-sft-mistral

（[HANDOFF.md](HANDOFF.md) の日本語訳です。内容が食い違う場合は英語版が正です。）

再開するときは最初にこれを読んでください。状況は [progress_jp.md](progress_jp.md) で一目で見られます。

## これは何か

`pascal-dialects-sft-mistral-v1`：tch-fpc の `samples/qwen-lora` の Pascal 方言の SFT データセットを、
**Qwen が書いたレコード・プロンプト・例を 1 件も含まない**ように作り直すもの（安全保障上の理由で
Qwen に由来するものを使えない人がいるため）。レコードはローカルの **devstral-small-2** が書き、
**Mistral Large 3** が支える（検索による few-shot の種のプール）。方言を 1 つずつ、**Unleashed Pascal から**。
tch-fpc の検証器（コンパイル、実行、出力の完全一致、heaptrc）と、静的な第二の検査の **rawpaco** で確かめる。

公開名（後で）：Hugging Face の `datasets/Tankoha/pascal-dialects-sft-mistral-v1`。
Qwen のデータセット v1〜v1.2 はそのまま残す。

## どこに何があるか

| 何 | どこ |
|---|---|
| 設計と理由 | tch-fpc の `docs/DESIGN_jp.md` **8.20 節**（英語版は `DESIGN.md`） |
| 生成ドライバ | tch-fpc の `samples/qwen-lora/gen/gen.bb` |
| データ仕様 | tch-fpc の `samples/qwen-lora/data-spec/`（spec-v5 にする） |
| 検証器 | tch-fpc の `samples/qwen-lora/work/bin/T25-eval/qlora_verify`（`--leak-check`） |
| 静的検査 | rawpaco。`7524a15` 以降からビルドする |
| 生成した実行 | tch-fpc の `samples/qwen-lora/work/gen/`（git の対象外） |
| Qwen のデータセット v1〜v1.2（過去のもの、混在） | `data/qwen/`（S3 から） |
| 新しいデータセットの系統 | `data/mistral/family.edn` |
| 組んだデータセット | `data/mistral/dataset-v1/` |
| このディレクトリ | この作業の引き継ぎと進み具合だけ |

## 規則（tch-fpc DESIGN 8.7 と 8.20 から）

- Claude が書くのは仕様、コード、誤りの統計、文章の修復ヒントだけ。レコード、プロンプト、
  few-shot の例、プールの要素は決して書かない・直さない。
- どのレコードも `gen/gen.bb` を通す。そうすれば `generator.*`、few-shot の ID、検証の結果が残る。
  サブエージェントがドライバを動かすのはよいが、レコードには触れない。
- 判定するのはコンパイラ。rawpaco がきれいでも、それだけでは合格にしない。
- 利用者の決まりごと：Ollama のサービス操作と sudo は利用者が行う。ホストに Python と Node は使わない。
  プロセスは PID で止める。push は頼まれたときだけ。

## 決定事項

- 2026-12-13：Unleashed から始める（利用者）。
- 2026-12-13：**`gen/gen.bb` の Unleashed の修復ヒント 4 つはそのまま使う**（利用者）。8.7 の規則では
  仕様にあたる。カードにはハーネス担当が書いたことを記す。
- 2026-12-13：**段階 0 の予算を承認**（Mistral Large 3 の種のプール、約 $5〜9）（利用者）。
- 2026-12-13：この作業の引き継ぎと進み具合は、tch-fpc の `docs/HANDOFF.md` と分けてこのディレクトリに置く（利用者）。
- 2026-12-13：**devstral-small-2 は Apache-2.0**（利用者が確認）。カードには Mistral Large 3 と並べて記す。
- 2026-12-13：**rawpaco は不合格の門にする**（利用者）。段階 0 から（`GEN_RAWPACO_REJECT=1`）。合格したレコードに
  MEM-001/003/004/005 か DEFENSE-001 の指摘があれば判定 `lint` にして修復を依頼する。MEM-002、SEC-001/002、
  HALLUC-001 は報告だけ。試行では指摘をすべて読み、誤検知は利用者に報告する。そのルールを門から外すかは利用者が決める。
- 2026-12-13：**`pascal-dialects-sft` に分ける（tch-fpc の DESIGN 8.21）**（利用者）。リポジトリは
  `tankoha/pascal-dialects-sft`、public で、作るのは利用者（S1 は空のリポジトリから始める）。質問 2〜4 は提案どおり：
  このディレクトリは新しいリポジトリのルートの `HANDOFF.md`/`progress.md`（と `_jp`）として取り込み、古いディレクトリは消す。
  `eval/` も移す。トークナイザの照合は tch-fpc の学習側に移す（T28）。tch-fpc のコミット `9486080`（#4）に記録。
- 2026-12-14：**このディレクトリを新しいリポジトリにする**（利用者）。ブランチは `main`、リモート `origin` は
  `tankoha/pascal-dialects-sft`。引き継ぎの履歴は残す。**GgufFile、GgufQuant、QwenTokenizer はひとまず写す**（利用者）。
  S2 で変えていないコードどうしを比べるため。T28 で消える。
- 2026-12-14：**Hermes のメインエージェントは Mistral Large 3**（利用者）。tch-fpc の `tasks/run-task.sh` は既定が GLM 5。
  ここに写した `tasks/run-task.sh` は既定を `mistral.mistral-large-3-675b-instruct` にした。このリポジトリのタスクを
  tch-fpc の台本で始めない。
- 2026-12-14：**Hermes のサブエージェントは devstral-small-2**（利用者）。tch-fpc の実行に影響しないよう専用のプロファイル
  `~/.hermes/profiles/pdsft` に置く（既定の複製。`delegation.model: devstral-small-2-64k`、Ollama の `localhost:11434`）。
  `tasks/run-task.sh` はそこで動き、サブが Qwen のとき、またはフックが許可されていないときは始めない。
  **そのプロファイルの 6 つのフックは利用者が一度承認する**（端末で `hermes -p pdsft chat`）。

## 利用者への質問

1. 後でよいもの（Unleashed には不要）：ほかの方言の順番（提案：Oxygene、fpc-delphi、Delphi、objfpc）と、
   このセットで Mistral 系のモデルを学習するか（tch-fpc の学習のサンプルは `qwen35` 専用）。

## 次（ローカル）

0. **分割（tch-fpc の DESIGN 8.21、すべて決定済み）。** データの作業をこのリポジトリ
   `tankoha/pascal-dialects-sft`（public。GitHub で作ったのは利用者）に移す。手順 S1〜S5 の後、ここで T26 と T27。
   - **S1 完了（2026-12-14）**：コミット `da29bdd`（tch-fpc の `9486080` からそのまま写した）と `eb7040b`
     （tch-fpc なしでビルド）。ユニットは `verify/`、`dataset/`、`eval/` に分けず `src/` に平らに置いた
     （`eval/src` はすでにタスクの元が使っている）。`./build.sh` で 3 つのプログラムがビルドでき、
     `bash .sdlc/ut-coverage.sh` で UT 331 件がすべて通り、`src/` のどのユニットも行 100 %（`QLORA_MODEL` なし）。
     2026-12-14 に push した。
   - **S2 完了（2026-12-14）**：tch-fpc の `9486080` と同じ日に並べて動かし、同じ結果。
     - UT：移した 11 本で、通ったテストが同じ（331 件、エラー 0、失敗 0）。
     - ITa の T19、T20、T22、T24、T25（`QLORA_MODEL` は tch-fpc の `build/models/Qwen3.5-0.8B-Q4_K_M.gguf`）：
       要約が同じ。T19 のデータセットのファイル、T20 の `results.tsv` と `report.md`、T24 の検証器の判定はバイト単位で一致。
       **ITa-T24-001 は両方で NG**（10 行中 1 行）：T24 より前の検証器（`1a3fff7`）が今は `oxy-ok.pas` を
       run-error 150 にする。T25 で直した .NET の食い違いで、分割とは関係ない。台本は古いユニットと M5 の回答を
       `TCH_FPC`（既定 `../tch-fpc`）から取り、libtch は要らない。
     - M5：1 840 件の回答すべてを `qlora_eval` で判定し直し、`results.tsv` は M5 のものとバイト単位で一致
       （`report.md` は H49 だけ違う。M5 のものは `--speed-ratio 0.875` で作り直してあるため）。
     - v1.2：tch-fpc の `work/dataset-v1.2/run.sh` と同じ引数の `qlora_dataset`（トークナイザ照合を含む、35 分）と
       `make-v12.bb`：実行の 5 ファイルとデータセット v1.2 の 5 ファイルがバイト単位で一致。
   - **S3 完了（2026-12-14）**：tch-fpc の `samples/qwen-lora/data/dataset-v1`、`-v1.1`、`-v1.2`
     （14 ファイル、60 MB）を `9486080` から `git archive` で `data/qwen/` へ写した。14 件すべてバイト単位で一致：
     git の blob ハッシュが `9486080` のツリーと同じで、tch-fpc の作業ツリーとの `cmp` でも違いはない
     （`9486080` の後にデータに触れた tch-fpc のコミットはない）。`data/qwen/family.edn`（過去のもので混在、
     `^qwen` と `^mistral\.` を許す。v1.2 の manifest は `qwen3.8-27b-128k:latest` が 4 991 件、
     `mistral.mistral-large-3-675b-instruct` が 64 件）と `data/mistral/family.edn`（`^mistral\.` と `^devstral` を許す。
     `:gen-model` は `pilot-devstral-hint` と同じ `ollama:devstral-small-2-64k:latest`、`:pool` は予定の
     `data/mistral/pools/fewshot-spec-v4.jsonl`）を足した。キーは `:family`、`:historical`、`:allow`、`:gen-model`、
     `:pool`、`:hints`、`:card-notes`、`:data-sets`。**`:allow` の型は文字列**で `#"..."` ではない：`gen.bb` は EDN を
     `clojure.edn` で読み、これには正規表現のリテラルがない。S4 で `re-pattern` にする。Hugging Face のデータセットは
     変えていない。push はしていない。
   - **次は S4**（T29、新しいセッションはここから）：`gen/gen.bb` に系統の層：`data/<系統>/family.edn` を読む、
     混ぜない門（`GEN_FAMILY` か `data/<系統>/runs/` の下の `OUT`）、`check-family DIR`、`data-spec/fewshot.jsonl` を
     `data/mistral/pools/fewshot-spec-v4.jsonl` へ移す、修復ヒントを `data-spec/repair-hints.edn` へ。テストも付ける。
     Hermes は `tasks/run-task.sh`（プロファイル `pdsft`）からだけ動かす。push は利用者が頼んだときだけ。
   - tch-fpc では `samples/qwen-lora/eval/work/verify/`（1 040 件、約 512 MB、ほとんど検証器のバイナリ）が
     コミットされている（`5748465`）。写していない。ここでは `eval/work/` を無視する。tch-fpc から消すかは S5 で。
1. **T26**（`gen/gen.bb`）：検索による few-shot（`GEN_FEWSHOT_POOL`、`GEN_FEWSHOT_K` 既定 2、`features` の
   Jaccard、次に話題、同点は MD5(ジョブ ID ‖ レコード ID)、同じジョブは選ばない、`generator.fewshot`）と、
   合格した実行からプールのファイルを書く `pool` コマンド。
2. **T27**（`gen/gen.bb`）：合格の後に rawpaco（`GEN_RAWPACO=<バイナリ>`、`GEN_RAWPACO_REJECT=0/1`、
   レコードの欄 `lint` にコミット・ルール・指摘、不合格にするときの判定は `lint`）。
3. data-spec を spec-v5 に（README、spec.md の 8 節）。
4. **段階 0**：プールの目標（Unleashed の 8 機能がそれぞれ 5 件以上、各話題 2 件以上、
   write/extend/convert/unit がそろう。約 60〜80 件）を網羅する Unleashed のジョブを Mistral Large 3 向けに組み、
   リーク検査付きで実行し、`pool` でプールのファイルを作る。プールに入れるのは rawpaco の指摘がないものだけ。
5. **段階 1**：`work/gen/pilot-devstral-hint` の 20 ジョブをプール（k = 2）付きで。あの実行の 9/20 と比べる。
   合格数、合格 1 件あたりの呼び出し回数、例の近似重複、rawpaco の指摘（すべて読む）を測る。rawpaco の誤検知は利用者に報告する（決定事項を参照）。
6. **段階 2**：Unleashed の本番。v1 の枠（fix 以外 900 件、8.16 の課題の種類と話題の枠、fix は 15 % に削る）。
   約 60〜70 時間の見積もり。先に利用者が `qwen-pascal-lora.service` を止める。
7. `qlora_dataset` で `data/mistral/dataset-v1/` へ、カード、Hugging Face の config `unleashed`（push は利用者）。

## セッションの記録

### クラウドの設計セッション（2026-12-13）

設計を tch-fpc の DESIGN 8.20 として書いた（ブランチ `claude/modest-rubin-d5h0jz` のコミット `3ac28a9`）。
利用者の回答：ヒントはそのまま、段階 0 の予算は承認、この作業用に別のディレクトリを作る。同じ日のその後：
devstral-small-2 のライセンスを確認（Apache-2.0）、rawpaco を不合格の門にした。
その後、利用者がデータの作業を専用のリポジトリに分けることを提案。計画は DESIGN 8.21 で、質問はすべて提案どおりに決まった。
実装も生成もしていない。

### ローカルのセッション（2026-12-14）

分割の S1：tch-fpc の `9486080` から共通の部分を写し、tch-fpc と libtorch なしでビルドし、
UT を動かした（331 件が通り、行 100 %）。push はしていない。
S2：UT、ITa 5 本、M5 の判定し直し、v1.2 の組み直しがすべて tch-fpc と同じ。
S3：データセット v1〜v1.2 を `data/qwen/` に写し（バイト単位で一致）、`family.edn` を 2 つ書いた。生成はしておらず、
レコードには触れていない。
