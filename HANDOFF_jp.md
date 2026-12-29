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
| 生成ドライバ | `gen/gen.bb`、系統は `gen/family.bb`、検索による few-shot は `gen/fewshot.bb`（テスト `bash tests/gen/run.sh`） |
| データ仕様 | `data-spec/`（2026-12-15 から spec-v5）。修復ヒントは `data-spec/repair-hints.edn` |
| 新しい系統の few-shot のプール | `data/mistral/pools/fewshot-spec-v4.jsonl` |
| 検証器 | `work/bin/qlora_verify`（`--leak-check`）、`./build.sh` で作る（S5 までは tch-fpc の `work/bin/T25-eval/`） |
| 学習前のトークナイザ照合 | tch-fpc の `qlora_tokenize --check`（T28）。ここには無い |
| 静的検査 | rawpaco。`7524a15` 以降からビルドする |
| 生成した実行 | tch-fpc の `samples/qwen-lora/work/gen/`（git の対象外） |
| Qwen のデータセット v1〜v1.2（過去のもの、混在） | `data/qwen/`（S3 から） |
| 新しいデータセットの系統 | `data/mistral/family.edn` |
| 組んだデータセット | `data/mistral/dataset-v1/`（Unleashed）、`data/mistral/dataset-v1-oxygene/`、`data/mistral/dataset-v1-objfpc/`、`data/mistral/dataset-v1-fpc-delphi/` |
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
- 2026-12-15：段階 0（利用者）：**プールを書く前に features の解析を直す**（GEN-FS-020〜022）、次に
  **`match` を先に埋める**：`data/mistral/family.edn` の Unleashed の 5 つ目の修復ヒント（`match X with` に対して）と
  `plan-more` の FEATURES/TOPICS で行った（次の 4）。
- 2026-12-16：段階 1（利用者）：**写しは修復せず落とす**（`GEN_COPY_REPAIR=1` で修復）。**段階 2 は固定の例を使う**：
  家族のファイル `data/mistral/pools/fewshot-spec-v4.jsonl`（全ジョブに同じ Unleashed 3 例、`GEN_FEWSHOT_POOL` は設定しない）。
  検索のプールは使わない。同じ門で固定は 8/20（`stage1-static`）、検索は 9、7、6、8 で受理に差はなく、固定がいちばん
  速かった（31 分、1 呼び出し 54 秒）（次の 5、6）。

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
   - **S4 完了（2026-12-14、T29）**：Claude が直接書いた（`gen.bb` はハーネスのコードで、Hermes のタスクではない）。
     `gen/family.bb`（純粋な関数）と `gen/gen.bb` の門：
     - どのコマンドも `GEN_FAMILY=<系統>` か `data/<系統>/runs/` の下の OUT が要る。両方あれば一致が要る。名前はそのまま
       比べ、パスは正規化する（`..`、シンボリックリンク）。拒むときは exit 2。
     - `GEN_MODEL` の既定は系統の `:gen-model`（決め打ちの既定はなくした）、few-shot のファイルの既定は `:pool`。
     - `run` は呼び出しの前に拒む：系統が許さないモデル、`data/<系統>/` の外の few-shot ファイル、**ない few-shot ファイル**
       （前は黙って例なしで動いた。例なしは `GEN_FEWSHOT=0`）、許されないモデルの例。`fewshot` はそういうモデルの
       元レコードを拒み、そのときは何も書かない。
     - **過去の系統（`qwen`）では `plan`、`plan-more`、`run`、`fewshot` を拒む**。`stats`、`quota`、`reverify`、
       `check-family` は動く。
     - 新しいコマンド：`check-family DIR`（DIR のすべての `*.jsonl` とプール：レコードのモデル、`generator.fewshot` の
       各ソースをプールの `:source`、次に `OUT/raw.jsonl` で引く。出どころ不明も指摘。指摘があれば exit 1、過去の系統は
       報告だけで exit 0）と `family`（効いている設定を出す）。
     - `data-spec/fewshot.jsonl` を中身を変えずに（`git mv`）`data/mistral/pools/fewshot-spec-v4.jsonl` へ。修復ヒントは
       コードから `data-spec/repair-hints.edn` へ（パターンは文字列。前の定義から機械的に作り、パターンと文の SHA-256 が
       前のコードと同じことをテストで確かめる）。中身は変えていないので spec-v4 のまま。
     - `data-spec/` はリポジトリのルートから読むようにした。`gen.bb` はどの作業ディレクトリからでも動く。
     - テスト：`tests/gen/cases/family.cases.md`（GEN-FAM-001〜021、先に書いた）、`bash tests/gen/run.sh`：
       21 テスト、86 アサーション、すべて通る。
     - 実データ：`GEN_FAMILY=mistral check-family data/mistral/pools` は指摘 0。tch-fpc の
       `work/gen/pilot-devstral-hint` も 0（few-shot のソースはプールで引ける）。`GEN_FAMILY=qwen check-family
       data/qwen/dataset-v1.2` は 22 754 件、すべて「few-shot … unresolved」（試行の raw は tch-fpc にある。モデルの
       指摘はない）、報告だけ。
     - まだつないでいないもの：データセットを組む手順で最初に `check-family` を動かし、指摘があれば止める（8.21）。
       `qlora_dataset` は Pascal なので、下の手順 7 の組む台本に入れる。
   - **S5 と T28 は済み（2026-12-14）**。tch-fpc（push していない）：`8d566db` T28、
     `qlora_tokenize --check REF MODEL DATA...`（データセットを `/tokenize` の参照と照合。v1.2 を 27B の参照と比べて
     5 055 / 5 055）。`7b71f28` S5（このリポジトリと照合した後、移した 1 631 ファイルを削除。利用者の判断で
     `eval/work/` も。`samples/qwen-lora/pdsft.sh` と README がここを指す。再利用する work の台本はこのリポジトリの
     データセット、`eval/`、`work/bin/` のバイナリを読む。あちらの UT ゲート 693/693）。
     ここ（T28 の残り半分、利用者の了承 2026-12-14）：`qlora_dataset` から `--model`/`--ref-tokens`（今は未知の
     オプション）と拒否理由 `tokenizer`、`tokenizer: no reference` を外した。カードは `Tokenizer check: by the
     training side.`。`GgufFile`、`GgufQuant`、`QwenTokenizer` とその UT、ケース表、フィクスチャ、T01/T02/T05 の
     文書を削除（tch-fpc のものと同一）。UT-DatasetCli-108 を廃止、111 と 112 を追加（Sonnet のサブエージェント）。
     T19 の ITa はもうモデルを使わず、`x-tokenizer` は `accepted`（33 件中 17 件）。tch-fpc から写したもの：T06 の
     ITa のケースと証跡、移したユニットの結果行（`test-results/ut.md`、`ita.md`、ここでは新規）、
     BUG-001/002/003/010/011（`docs/defects.md`、ここでは新規）。UT ゲート 190/190、行 100 %。ITa ゲートは
     43/43 件実行、OK 42、NG 1：ITa-T24-001（BUG-012：T25 より前の比較用フィルタはこのホストで Oxygene を
     動かせない。tch-fpc のローカルセッション19 から既知）。
     v1.2 を照合なしで再構築した（`work/v12-rebuild/`）：`valid.jsonl` は同一。1 件だけ違う：`unleashed-00345`
     （raw 1304 行目）が `verify: wrong-output` で拒否された（受理 5 503、拒否 33。照合ありでは 5 504 と 32）。
     単独で検証すると 3 回中 3 回受理。切り分け済み（`work/u345-probe.sh`、`.txt`）：プログラムは `for parallel` で
     0..9 をロック付きのスタックに積み、整列せずに取り出し順で出力するので、出力はスレッドの順に左右される。
     検証器と同じコンパイラとフラグで作り、標準出力をファイルにして単独 300 回中 34 回、全 CPU に負荷をかけて 300 回中 6 回が
     `expected_stdout` と違った（例 `1 9 8 7 6 5 4 3 2 0`）。このレコードは v1、v1.1、v1.2 の train に入っている
     （どれも 1 回の検証で受理）。カードの違いはそこと照合の行だけ。`data/qwen/` の v1.2 は変えていない
     （レコードには触れていない）。
     v1.2 の `unleashed.parallel`（185 件）と `unleashed.async`（198 件）の全件（`work/par-scan/`、検証器と同じビルド、
     各 1000 回、4 並列、標準出力と標準エラーは検証器の `poUsePipes`/`poStderrToOutPut` と同じくパイプ）：12 件が
     少なくとも 1 回 `expected_stdout` と違う出力を出した。11 件は train、`unleashed-01203-fix` は valid（2026-12-15 訂正。以前は「すべて train」と書いていた）。parallel：00261（69 回）、00345（62）、
     00568（40）、01677（10）、00868（7）、00076、00712（各 5）、00004、00004-fix、00784（各 4）。async：01203-fix（5）、
     01203（3）。出力は実行ごとに変わる（順序、合計、件数、状態名）。00261 は反復の間で大域変数 `EqPos` と `P` を
     共有している（`role=min` のような値）。コードを読んだのは 00345 と 00261 だけ。標準出力をファイルにすると、
     タスクの中から出力する async のレコードは順序が変わる（01143 は 1000/1000、00164 は 421/1000。パイプでは各
     0/200）：FPC の `Output` はスレッドごと。検証器は 1 件を 1 回しか動かさないので、こうしたレコードは偶然通る。
     レコードには触れていない。データ仕様はすでに出力の順序を固定するよう求めている（`data-spec/dialects.md` の
     unleashed の規則）。
     Hermes は `tasks/run-task.sh`（プロファイル `pdsft`）からだけ動かす。push は利用者が頼んだときだけ。
1. **T26**（`gen/gen.bb`）：検索による few-shot（`GEN_FEWSHOT_POOL`、`GEN_FEWSHOT_K` 既定 2、`features` の
   Jaccard、次に話題、同点は MD5(ジョブ ID ‖ レコード ID)、同じジョブは選ばない、`generator.fewshot`）と、
   合格した実行からプールのファイルを書く `pool` コマンド。
   **2026-12-15 完了**（Claude が直接書いた。未コミット）：
   - `gen/fewshot.bb`（純粋な関数）：`select-examples` はジョブの方言のプール項目から、`origin_job` がジョブと
     等しいもの（ID、方言、課題の種類、話題、features、言語。ID が同じだけでは同じジョブではない）を除き、
     Jaccard、同じ話題、`<ジョブ ID>\t<source>` の MD5 の順に並べる。**「レコード ID」には出所 `OUT:ID` を使う**：
     レコード ID は実行をまたいで重なるため。タブは `a`+`bc` と `ab`+`c` を分ける。`features` のない項目（静的な
     few-shot の行）は `job.features` を使うので、spec-v4 のファイルもプールとして使える。
   - `gen/gen.bb`：`GEN_FEWSHOT_POOL=F` が静的なファイルに代わる（空文字は未設定と同じ）。ファイルがない、
     `data/<family>/` の外、許されないモデルの例を含む、`GEN_FEWSHOT_K` が正の整数でない、のどれでも呼び出しの前に
     拒否する。`generator.fewshot` には選んだ出所が入る（これまでどおり）。`pool OUT FILE`：OUT のレコードのうち、
     受理、fix 以外、`generator.leak_check` が true、`lint.hits` が空（T27 はこのキーを保つこと）のものから、
     `data/<family>/` の下の新しい FILE を書く。許されないモデルのレコードがあれば止まる。項目が 1 つも残らなければ
     exit 1 で何も書かない。除外の件数と、方言ごとの機能・話題・課題の種類の件数（段階 0 の網羅の目標）を出す。
     `pick OUT`：`OUT/jobs.edn` の各ジョブが受け取る例を出す（呼び出しなし）。`family` はプールと k を出す。
   - `gen/family.bb`：`check-family` は `generator.fewshot` の出所を `:pool` だけでなく
     `data/<family>/pools/*.jsonl` のすべてで引く。
   - テスト：`tests/gen/cases/fewshot.cases.md`（GEN-FS-001〜018、先に書いた。018 は下の試行の後に追加）、
     `tests/gen/fewshot_test.bb`。`bash tests/gen/run.sh`：T29 は 21 件／アサーション 86、T26 は 18 件／109、
     すべて通る。`run` のケースは偽の Ollama（127.0.0.1 の http-kit）と偽の検証器を使い、レコードの
     `generator.fewshot` と chat の要求の例の組がちょうど期待どおり（k 2 と 1）。
   - 実データ：`pilot-devstral-hint` の 20 ジョブに spec-v4 のファイルをプールとして `pick`：40 行、再実行で同一。
     数行を手で確認した（例：ジョブ 00008 は `async`+`inline-var`、functional → pilot3:00008 が Jaccard 1、同じ話題）。
     その実行に `pool`：項目 0（24 行：不合格 11、fix 4、受理だが **`generator.leak_check` なし** 9。T24 より前の実行）
     → exit 1。`check-family`：`data/mistral/pools` も試行も指摘 0。
   - 未実施：実レコードで項目のできる `pool`（リーク検査付きのレコードがまだない。段階 0 で作る）、プールを使った生成。
     tch-fpc DESIGN 8.18 に T26 の行がない。ケース表を基準とし、8.20 の「レコード ID」は出所と読む（上記）。設計への申し送り。
2. **T27**（`gen/gen.bb`）：合格の後に rawpaco（`GEN_RAWPACO=<バイナリ>`、`GEN_RAWPACO_REJECT=0/1`、
   レコードの欄 `lint` にコミット・ルール・指摘、不合格にするときの判定は `lint`）。
   **2026-12-15 完了**（Claude が直接書いた。未コミット）：
   - `gen/lint.bb`：受理されたレコードのソース（ユニットを名前順、最後に `main.pas`。検証器に渡すのと同じ）に
     rawpaco を `--format=json --fail-on=warning --only=` MEM-001〜005、DEFENSE-001、SEC-001/002、HALLUC-001 で
     かける。門は MEM-001/003/004/005、DEFENSE-001。exit 0/1 は結果、それ以外の exit や JSON 配列がない出力は
     実行を止める（exit 4、`rawpaco failed`）。rawpaco は JSON の前に stdout へバナーを 1 行出すので読み飛ばす。
   - `gen/gen.bb`：`GEN_RAWPACO`（パス、または `PATH` 上の名前。rawpaco は作業ディレクトリで動くので絶対パスに
     直す）、`GEN_RAWPACO_REJECT` は 1（既定。決定事項どおり）か 0。最初の呼び出しの前に、ファイルがあり実行
     でき、ドライバの引数での試し実行が通ることを確かめる（MEM-005 のない古い rawpaco は `--only` で exit 2 に
     なり拒否される）。門が有効なとき、門のルールの指摘は判定 `lint`、detail は `<ルール> <ファイル>:<行>
     <メッセージ>; ...`、修正依頼は**一般の文**（"The reply was not accepted (lint …)"）。新しいプロンプトの文は
     書いていない。専用の文面は `flaky-output` と同じく利用者の判断。レコード（とその `-fix`）には `lint` =
     `{rawpaco <コミット、-dirty>, rawpaco_sha256, rules, gate, reject, hits}`。**Oxygene は検査しない**（測って
     いない）。`family` は rawpaco の行を出す。`pool`（T26）は項目に `lint` を残し、
     `without lint (rawpaco not run): N` を出す。
   - rawpaco には `--version` がない。コミットはバイナリのある git の作業ツリーのもの（ここでは `7524a15`。
     バイナリの更新時刻 12/13 17:32 は MEM-005 のソースより後で、ツリーは変更なし）と、バイナリの SHA-256。
   - テスト：`tests/gen/cases/lint.cases.md`（GEN-LINT-001〜015、先に書いた）と GEN-FS-019。
     `tests/gen/lint_test.bb` は偽の rawpaco スクリプトを使う。
     `GEN_TEST_RAWPACO=~/claude-work/rawpaco/src/rawpaco bash tests/gen/run.sh`：T29 21/86、T26 19/111、
     T27 15/94（013 は実物）、すべて通る。変数がなければ 013 は飛ばす。
   - 実データ（`work/t27/pilot-lint.*`、`pilot-leak.*`）：`pilot-devstral-hint` の受理レコードに rawpaco
     `7524a15` と `work/bin/qlora_verify --leak-check`。門の指摘：00011 MEM-003 `Account`（heaptrc のリーク 1）、
     00012 MEM-003 ×3 `Account1..3`（リーク 3）、00018 MEM-004 デストラクタのない `FItems`（リーク 2）。
     すべて読み、すべて本当のリークで、誤検知はない。残り 5 件は指摘なし。そのうち 00001 は 2 ブロックの
     リークを rawpaco が見逃し、00020 はいまは `flaky-output` 35/100（T30）。あの試行は T24 より前なので、
     その 9/20 には今のドライバなら不合格にするレコード（leak、lint、flaky）が含まれる。
   - 未実施：rawpaco を有効にした生成（Ollama/Bedrock）。`lint` の修正依頼の文面（利用者）。
3. **T30**（tch-fpc DESIGN 8.18、利用者の判断 2026-12-15）：検証器が並行プログラム（ソースに `for parallel`、`async`、
   `await`、`lock(`、`TThread`、`BeginThread` のどれか）を最大 N 回実行する（`--repeat N`、既定 100）。出力が違えば
   `flaky-output`。データセットを組む前（手順 7）に要る。その後 data-spec を spec-v5 に（README、spec.md の 8 節、
   `verify: flaky-output`）。
   **2026-12-15 完了**（未コミット）：文書 `T30-*`、ITa `tests/ita/T30-run.sh`（12/12 OK。v1.2 の 12 件を既定で：
   00261、00568、00868、00076、00784 が `flaky-output`、00345 は 1 回目で `wrong-output`、6 件は受理）。
   spec-v5 は **2026-12-15 完了**（未コミット）：README（見出し、spec-v5 の行、`data/mistral/pools/` の few-shot ファイルと
   プール）、spec.md の 8 節（検索による few-shot、リーク検査、繰り返し実行、rawpaco と `lint`）と 2 節の欄 `lint`、
   spec.md・dialects.md・topics.md の版の見出し。
   gen.bb には `1734f47` から `flaky-output` 専用の修正依頼文がある（Devstral が下書き）。`lint` の修正依頼は一般の文の
   まま（文面は利用者の担当）。注意：`qlora_dataset` は rawpaco をかけず、レコードの `verify` も読まないので、
   データセットは gen.bb が受理したレコードから組むこと（`lint` のレコードは検証器をもう一度通ってしまう）。
4. **段階 0**：プールの目標（Unleashed の 8 機能がそれぞれ 5 件以上、各話題 2 件以上、
   write/extend/convert/unit がそろう。約 60〜80 件）を網羅する Unleashed のジョブを Mistral Large 3 向けに組み、
   リーク検査付きで実行し、`pool` でプールのファイルを作る。プールに入れるのは rawpaco の指摘がないものだけ。
   **実行 2026-12-15（Claude、ローカル）。一度目標に届かず止め、その後に埋めた（下）**：`data/mistral/runs/stage0`（git の対象外）、
   Mistral Large 3、固定の few-shot `fewshot-spec-v4.jsonl`、ヒント、リーク検査、rawpaco `7524a15`（reject 1）、
   3 並列、シード 20261215/16/17。240 ジョブ（20＋100＋120）、受理 120（50 %。試行の 20 は 60 %）、fix レコード 65。
   最終の判定：accepted 120、compile-error 66、wrong-output 36、timeout 7、no-sections 5、run-error 3、
   flaky-output 2、leak 1。log の呼び出し 769（ジョブあたり 3.2、受理 1 件あたり 6.4）、ほかに最初の起動で
   VERIFY を相対パスで渡して失った最大 3 回（検証器は別のディレクトリで動くので VERIFY は絶対パス）：約 $5.0。
   rawpaco：どの試行でも門のルールの指摘 0（`lint` の判定なし）。受理レコードへの報告だけの指摘が 1 件、
   00008 の SEC-001（`'Data from source ' + IntToStr(...)`）で**誤検知**（"from" を SQL と読んだ）。`pool` はこの
   レコードを除く。flaky-output：試行 7 回、最終レコード 2 件。試しのプール（`stage0/pool-trial3.jsonl`、
   119 件、プールのファイルではない）：write 80、extend 15、convert 16、unit 8。機能 async 10、autofree 19、
   class 21、collections 22、exception 33、generic 12、if-expr 20、inline-var 23、interpolation 30、**match 1**、
   method-pointer 9、parallel 10。話題は **games 1、text-report 1** 以外すべて 4 件以上。不足の理由：受理された
   `match` のジョブ 22 件のうち `match` を残したのは 1 件（Large 3 はコンパイルエラーの後 `match` を外す。
   `match` のジョブのコンパイルエラー 90 件中 36 件が `":" expected but ... found`）。games は 14 件中 1、
   text-report は 8 件中 1 しか受理されない。同じ計画のままジョブを足しても予算内で `match` 5 件には届かない。
   **見つけた不具合、修正済み（利用者：「先にパーサを直す」）**：`parse-record`（gen.bb）は `### features` 以降を
   すべて取っていたので、受理レコード 3 件（00023、00116、00166）の features に散文（"Key improvements: ..." など）が
   入り、プールの例の返答（fewshot.bb の `reply-text`）にも出るところだった。いまは `parse-features`（fewshot.bb）が
   最初の空行までをカンマと改行で区切る。`pool` は小文字の ID でない機能を持つレコードを除く（`bad features`）ので、
   この 3 件（直していない）はプールに入らない。ケース GEN-FS-020〜022（先に書いた。010 の除外の内訳に
   `bad-features 0` が増えた）。本物の rawpaco で `bash tests/gen/run.sh`：T29 21/86、T26 22/125、T27 15/94、
   すべて合格。作られた ID `unleashed.set-enum` は ID の形なので 1 件残る。
   **不足を埋めた（利用者：「match を先に埋める」）**：Unleashed の 5 つ目の修復ヒントを `data/mistral/family.edn` の
   `:hints` に置いた（data-spec/ ではない）。`":" expected but "WITH" found` のとき、`match X of ... _: ... end` の形を
   式と文の例 1 つずつで示し、`match` を残すよう言う。どちらの形も `~/unleashed/fpc` で確かめた（`with` の形でこの
   メッセージ、ヒントの 1 行の形はコンパイルでき出力も正しい）。`plan-more` に TYPES の後の `[FEATURES [TOPICS]]`
   を足した（`-` は既定）：新しいジョブの最初の機能と話題を順に割り当てる。知らない ID と話題は拒む。既定の乱数の
   引き方は同じ（段階 0 の 240 ジョブを作り直して一致）。ケース `tests/gen/cases/plan.cases.md` の GEN-PLAN-001〜005
   （先に書いた）、`tests/gen/plan_test.bb` を `run.sh` に追加：T29 21/86、T26 22/125、T27 15/94、plan 5/42、すべて合格。
   4 回目：`unleashed.match` を最初にした 30 ジョブ（シード 20261218）、受理 12、うち 8 件が `match` を残す。呼び出し
   108、うち 20 回で新しいヒント。5 回目：games・text-report の 40 ジョブ（シード 20261219）、受理 12。
   **合計：310 ジョブ、受理 144（46 %）、fix レコード 77。判定 accepted 144、compile-error 89、wrong-output 50、
   timeout 13、no-sections 8、run-error 3、flaky-output 2、leak 1。log の呼び出し 1 025 ＋失った最大 3 ≈ $6.7。**
   rawpaco：どの試行でも門の指摘 0、報告だけの指摘 1（00008 SEC-001、誤検知）。flaky-output：試行 7、最終 2。
   **プールのファイル `data/mistral/pools/stage0-spec-v5.jsonl`（310 ジョブ全体から書き直した。未コミット）：140 件**。
   除外は不合格 166、fix 77、lint 1、bad features 3。すべてに `lint` がある。種類 write 94、extend 17、convert 19、
   unit 10。機能 async 11、autofree 23、class 21、collections 25、exception 37、generic 13、if-expr 24、inline-var 29、
   interpolation 36、match 9、method-pointer 10、parallel 11（ほかに作られた `unleashed.set-enum` 1）。話題 algorithms 7、
   containers 8、dates 7、errors 10、floating 9、functional 7、games 8、generics 16、geometry 4、matrices 8、numbers 7、
   objects 5、parsing 8、records 11、simulation 6、state 4、strings 8、text-report 7。**目標を満たす**（機能はすべて
   5 件以上、話題はすべて 2 件以上、4 種類）。`pool` は条件を満たすレコードを全部入れるので予定の 60〜80 件より多い。
   `check-family data/mistral/pools`：指摘 0。
5. **段階 1**：`work/gen/pilot-devstral-hint` の 20 ジョブをプール（k = 2：`GEN_FEWSHOT_POOL=<段階 0 のプール>`、
   先に `pick` で確かめる）付きで。あの実行の 9/20 と比べる。
   合格数、合格 1 件あたりの呼び出し回数、例の近似重複、rawpaco の指摘（すべて読む）を測る。rawpaco の誤検知は利用者に報告する（決定事項を参照）。
   **実行 2026-12-15（Claude、ローカル）**：`data/mistral/runs/stage1`（git の対象外）。`jobs.edn` は tch-fpc の
   `samples/qwen-lora/work/gen/pilot-devstral-hint` から変えずに写した（向こうの raw.jsonl と log.jsonl は残っておらず、
   tch-fpc HANDOFF の 9/20 だけが残る）。先に `pick` で確かめた（`work/stage1-pick.txt`：全ジョブに 2 件、ほとんど
   Jaccard 1.0、同じ話題は 40 件中 7）。devstral-small-2-64k、プール `stage0-spec-v5.jsonl`（k = 2）、ヒント、
   リーク検査、rawpaco `7524a15`（reject 1）、2 並列、VERIFY は絶対パス。先に利用者が `qwen-pascal-lora.service`
   を止めた（GPU 各 17 GB のうち 15.5 GB を使っていた）。10:11〜10:45、34 分。
   **受理 12/20（60 %）**、ほかに fix レコード 3。最終の判定：accepted 12、compile-error 3、wrong-output 3、leak 1、
   timeout 1。呼び出し 56 回、**受理 1 件あたり 4.7 回**、平均応答 72 秒。log の判定：compile-error 26、accepted 12、
   wrong-output 11、leak 3、run-error 2、flaky-output 1、timeout 1。ヒントは 2 回。`pilot-devstral-hint` の 9/20 は
   T24/T27/T30 より前（leak、lint、flaky の門なし）：いまの門を外せば今回は最大 14（00002 は 3 回の修復すべてで
   leak、00009 の 2 回目は flaky 2/100）。
   **rawpaco**：受理レコードへの指摘はどのルールも 0（15 件の `lint.hits` はすべて空）、log に `lint` の判定なし。
   読むべき誤検知はない。**flaky-output**：試行 1 回（00009、2/100）、最終レコード 0。
   **`match`**：3 ジョブとも残らなかった（00017 は外して受理、00005 と 00012 は wrong-output）。
   **例の写し**（`work/stage1-dup/`、qlora_dataset と同じ計算：正規化したコードブロックの 5-gram Jaccard）：
   受理 12 件のうち 3 件が見せた例に対して 0.5 以上。00010 **1.000**（stage0 00070：プロンプトも回答もそのまま。
   `ja` のジョブなのに英語）、00018 0.988（stage0 00222：変換元が例のプログラム）、00016 0.543（stage0 00232 の
   プログラムを拡張）。残りは 0.415（00006）以下。プール全体に対しても、ほかに 0.5 以上の組はない。プールの
   レコードはデータセットに入るので qlora_dataset はこの 3 件を落とす：**残るのは 9 件で、9/20 と同じ**。
   12 件中 3 件の写しは 8.20 の「多い」にあたる。
   **見つけた不具合（未修正、報告済み）**：00010 は 1 回目の修復で例を写した（0 回目はコンパイルエラーの CSV パーサ）。
   そのため `unleashed-00010-fix` は、壊れた CSV パーサと無関係なジェネリックのスタックの組になっている（Jaccard
   0.023。ほかの fix レコードは 0.973 と 0.817、段階 0 の最小は 0.231）。gen.bb は受理された修復なら何でも fix
   レコードにし、壊れた原本との関係もジョブの言語も確かめない。
   利用者の判断：規則（9/20 より悪くない）は、そのままの件数なら検索を残す側だが、写しを除くと 9 = 9。案：
   プールから選んだ固定の few-shot（8.20 の代わりの案）、検索のまま gen.bb に写しの検査を足す（見せた例に
   0.5 以上の回答と、原本と無関係な fix レコードを落とす）、またはその両方。
   **写しの門を追加（利用者：「A: 写しの門」、2026-12-15。未コミット）**：`gen/copy.bb` は qlora_dataset の計算
   （`ExtractBlocks`、`NormalizeSource`、`LexTokens`、5-gram の FNV-1a 64、Jaccard。UTF-8 のバイト単位）をそのまま
   なぞる。`run` は受理した回答を、そのジョブに見せた各例の回答の節と比べ、0.5 以上なら判定 `copy`（詳細
   `answer is <J> similar to example <n> (<source>)`）と一般の修復依頼（専用の文言は `lint` と同じく利用者が決める）。
   `GEN_COPY_CHECK=0` で切る。レコードに `generator.copy_check`、`family` に門の行。ケース `tests/gen/cases/copy.cases.md`
   の GEN-COPY-001〜007（先に書いた。001 の値は `DatasetFilter` を呼ぶ `work/copy-oracle/oracle` で、入力は
   `tests/gen/fixtures/copy/`）。`run.sh`：T29 21/86、T26 22/125、T27 15/94、plan 5/42、copy 7/40、すべて合格。
   実データ：段階 1 の受理回答と見せた例の 24 組は `work/stage1-dup` と同じ値（小数 3 桁）で、門が拾うのはちょうど
   00010（1.000）、00018（0.988）、00016（0.543）。段階 0 の受理 144 件と固定の例 3 件：指摘 0（最大 0.303）。
   未実施：上の fix レコードの不具合（壊れたソースと無関係な回答の fix レコード）は写しの門では検査しない。
   段階 1 は門付きで流し直していない。
   **写しの門付きで流し直し（利用者：「流し直す」、2026-12-15。Claude、ローカル）**：`data/mistral/runs/stage1-copy`
   （git の対象外）。`jobs.edn` は `stage1` のものをそのまま、ほかの設定も `stage1` と同じ（`family`：
   `copy check on (Jaccard >= 0.5)`）。11:19〜12:21、62 分。
   **受理 7/20（35 %）**、ほかに fix 2。最終の判定：accepted 7、compile-error 4、copy 2、leak 2、wrong-output 2、
   run-error 2、no-sections 1。呼び出し 71 回、**受理 1 件あたり 10.1 回**（`stage1` は 12/20、4.7）、平均応答 104 秒。
   log の判定：compile-error 28、wrong-output 12、copy 7、accepted 7、leak 6、no-sections 5、run-error 5、flaky-output 1。
   ヒントは 2 回。
   **`copy`**：2 ジョブで試行 7 回、**修復で写しでなくなったのは 0**。00006 は 4 回とも stage0 00138 の写し（毎回 0.582。
   `stage1` では同じジョブが 0.415 で受理）、00016 は 1〜3 回目が stage0 00232 の写し（毎回 0.598）。一般の修復依頼が
   モデルに伝えるのは `The reply was not accepted (copy answer is 0.582 similar to example 1 (data/mistral/runs/stage0:...))`
   だけで、devstral は毎回ほぼ同じ返答を返した。専用の文言（例とは別のプログラムを書け）にするかは利用者が決める。
   **最終の受理レコードと見せた例**：最大 0.086（00008 と stage0 00068）。プール全体に対しても最大 0.117。rawpaco：
   指摘 0（受理 9 件の `lint.hits` はすべて空、`lint` の判定なし）。flaky-output：試行 1 回（00009、9/100）、最終 0
   （00009 は次の修復で受理）。`match`：00005 と 00017 が features に `match` を残して受理、00012 は run-error。
   **壊れた原本と無関係な fix レコード**（数えただけで直していない）：2 件中 1 件、`unleashed-00013-fix`（Jaccard
   0.005。00011-fix は 0.658）。geometry のジョブで矩形の重なりのプログラムが 2 回失敗し（`Max` が見つからない）、
   修復で GCD のプログラムが返った。つまり受理された 00013 自体もジョブから外れている（話題 geometry、`ja` のジョブで
   英語の GCD のプロンプト）。`stage1` の 00010 と同じ形（あちらは 3 件中 1 件）。例の写しではない（最大 0.014）ので
   写しの門には見えない。
   ほか：00003 は 4 回とも no-sections（毎回出力 6 000 トークン、310 秒：返答が長さの上限に達した）。
   読み：2 回の実行でジョブの結果が入れ替わる（今回だけ受理：00005、00009。今回だけ不合格：00001、00006、00010、
   00014、00015、00016、00018）ので、20 ジョブでは 9 と 7 の差ははっきりしない。ただ門は 7 回の呼び出しを使って
   レコードを 1 件も取り戻さず、受理 7 件のうち 1 件はジョブから外れている。「9/20 より悪くない」は満たさない（7 < 9）。
   **写しの専用の修復依頼（利用者：「専用の文面を作る」、2026-12-15。未コミット、まだ流していない）**：`copy` には
   専用の修復依頼を送る（`gen/copy.bb` の `copy-repair-text`）。どの例か（番号と、例のジョブ行の id。例：`example-001`）、
   類似度としきい値 0.5 を示し、例は書式を見せるだけだと伝えて、別のプログラム（自分の着想、構成、名前、出力）を求める。
   extend と convert のジョブでは元のプログラムも自分で用意させ、expected_stdout も新しく書かせる。同じ例の写しが続いたら
   「Your previous reply was a copy too」を足す。GEN-COPY-008/009 を追加し、`tests/gen/run.sh` はすべて通る
   （copy は 9 テスト、58 アサーション）。devstral の写しが直るかは測っていない（段階 1 をもう一度流す必要がある）。
   **写しの専用の修復依頼付きで流し直し（利用者：「流し直す」、2026-12-15。Claude、ローカル）**：
   `data/mistral/runs/stage1-copy2`（git の対象外）。ジョブと設定は `stage1-copy` と同じ（`family`：`copy check on`）。
   12:38〜13:19、41 分。

   | | stage1 | stage1-copy | stage1-copy2 |
   |---|---|---|---|
   | 写しの門 / その修復依頼 | なし / – | あり / 一般 | あり / 専用 |
   | 受理（fix 以外） | 12（写しを除くと 9） | 7 | **6** |
   | fix レコード | 3 | 2 | 3 |
   | 呼び出し、受理 1 件あたり | 56、4.7 | 71、10.1 | 71、**11.8** |
   | 平均応答 | 72 秒 | 104 秒 | 67 秒 |
   | `copy` の試行（ジョブ） | – | 7（2） | 3（1） |
   | 修復で写しでなくなった数 | – | 0 | **0** |
   | 最終の受理と見せた例の最大 | 1.000 | 0.086 | 0.280 |
   | rawpaco の指摘 | 0 | 0 | 0 |
   | flaky-output 試行 / 最終 | 1 / 0 | 1 / 0 | 0 / 0 |
   | 原本と無関係な fix レコード | 3 件中 1 | 2 件中 1 | **3 件中 0** |

   最終の判定：accepted 6、compile-error 7、wrong-output 5、leak 1、copy 1。log：compile-error 46、wrong-output 12、
   accepted 6、copy 3、timeout 3、leak 1。ヒント 1 回。**`copy`**：00010 だけ。0 回目にコンパイルの通らない CSV パーサを
   書き、1 回目に stage0 00070 を写し（1.000、`stage1` と同じ）、専用の修復依頼の後は 0.597、0.597（2、3 回目）：依頼で
   回答は動いたが 0.5 を下回らず、最終レコードは `copy`。`stage1` で写しだった 00016 と 00018 は、今回は 1 回目に写しなしで
   受理（見せた例に対して 0.151、0.114）。プール全体に対しては最大 0.377（00018 と stage0 00227）。fix レコード：
   00011-fix 0.314、00013-fix 0.945、00014-fix 0.732。どれも壊れた原本と同じプログラム。00006：0〜2 回目が timeout
   （10 秒）、最後は compile-error。`match`：残ったものなし（00005、00012 は compile-error、00017 は wrong-output）。
   読み：受理されるジョブは実行ごとに違う（stage1 の写しを除いたもの：01 06 08 11 13 14 15 17 19。stage1-copy：
   05 08 09 11 13 17 19。stage1-copy2：04 11 13 14 16 18）。3 回とも受理されたのは 11 と 13 だけ。20 ジョブでは 9、7、6 の
   差は分けられないが、門付きの実行はどちらも 9 に届かず、専用の修復依頼は写し 3 回のうち 0 回しかレコードにできず、
   受理 1 件あたりの呼び出しは 2 倍を超えた（段階 2 の 60〜70 時間の見積もりは 7.3 回が前提）。
   **段階 1 の 3 回の失敗（利用者：「失敗の中身を調べる」、2026-12-16。Claude）**：生成の設定は 3 回とも同じ（モデルの
   digest、温度 0.7、ジョブごとの例 2 件）なので、12/7/6 は生成の揺れ（20 ジョブ中 13 件で回ごとに結果が変わる）。初回の
   回答は 20 件中 12、12、16 件がコンパイルエラー。エラーはばらける：`uses` の書き忘れ（`TList`、`TStringList`、`Max`、
   `StrUtils`、`specialize`）、予約語 `library` を名前に使う（3 回とも）、大文字小文字の違いによる重複（`Result`/`RESULT`、
   `book`/`Book`）、`Random`/`Randomize` の引数、そのほかの構文エラー。出力違い：空白や桁揃え、予想した値の誤り、実数の
   書式。00009 は乱数を出力する。スクリプトは `work/fail/`。
   **不具合の修正（利用者：「直す」）**：unit ジョブ 00020 は 3 回の試行 9 回すべてが `Illegal unit name: TrafficLightUnit
   (expecting PROGRAM)`。devstral は `{$mode unleashed}` を `unit X;` の上に書き（仕様は下。FPC はどちらも通す）、`verify` は
   `unit` が先頭のブロックだけを unit としていたので、unit が `main.pas` になっていた。`unit-name` が空白とコメント（指令を
   含む）を先に読み飛ばすようにした（`qlora_dataset` と同じ）。GEN-BLK-001〜006（`tests/gen/blocks_test.bb`）、
   `tests/gen/run.sh` はすべて通る。`stage1-copy2` の 00020 の最後の回答を本物の検証器で再生すると、unit が見つかり、
   修復できるエラー（`Sleep` が見つからない）で止まる。未コミット。
   **unit の修正入りで流し直し（利用者：「流し直す」、2026-12-16。Claude、ローカル）**：`data/mistral/runs/stage1-unit`
   （git の対象外）。gen.bb は `bb50277`、ジョブと設定は `stage1-copy2` と同じ（`family`：`copy check on`）。
   00:17〜01:01、44 分。

   | | stage1 | stage1-copy | stage1-copy2 | stage1-unit |
   |---|---|---|---|---|
   | 写しの門 / 修復依頼 / unit の修正 | なし / – / なし | あり / 一般 / なし | あり / 専用 / なし | あり / 専用 / あり |
   | 受理（fix 以外） | 12（写しを除くと 9） | 7 | 6 | **8** |
   | fix レコード | 3 | 2 | 3 | 5 |
   | 呼び出し、受理 1 件あたり | 56、4.7 | 71、10.1 | 71、11.8 | 69、**8.6** |
   | 平均応答 | 72 秒 | 104 秒 | 67 秒 | 72 秒 |
   | `copy` の試行（ジョブ） | – | 7（2） | 3（1） | 4（1） |
   | 修復で写しでなくなった数 | – | 0 | 0 | **0** |
   | 最終の受理と見せた例の最大 | 1.000 | 0.086 | 0.280 | 0.415 |
   | rawpaco の指摘 | 0 | 0 | 0 | 0 |
   | flaky-output 試行 / 最終 | 1 / 0 | 1 / 0 | 0 / 0 | 2 / 1 |
   | 原本と無関係な fix レコード | 3 件中 1 | 2 件中 1 | 3 件中 0 | **5 件中 0** |
   | log の `Illegal unit name` | 2 | 3 | 4 | **0** |

   最終の判定：accepted 8、compile-error 4、leak 3、wrong-output 3、flaky-output 1、copy 1。log：compile-error 34、
   wrong-output 17、accepted 8、leak 4、copy 4、flaky-output 2。ヒント 1 回。
   **unit ジョブ**：`Illegal unit name` は消えた。2 件とも受理されなかった。00020：compile-error（`TrafficLightUnit.pas(25,5)`：
   `Sleep` が見つからない。unit は自分のファイルになった）、その後 1〜3 回目は wrong-output（信号の変化を出力するが
   expected_stdout と合わない）。00019：compile-error（`CSVParser.pas(50,11)`：メンバ `AddStrings` がない）、wrong-output 2 回、
   最後は leak 3。
   **`copy`**：00018 だけ。4 回とも stage0 00102 の写しで 1.000（毎回出力 880 トークン、同じ返答を 4 回。最初の回答から写し）。
   専用の修復依頼でもまったく動かなかった。最終の受理と見せた例の最大は 0.415（00016 と stage0 00232。`stage1` の 00006 と
   同じ値）、プール全体でも同じ。fix レコードは 0.476〜0.971 で、どれも原本と同じプログラム。flaky-output：00009 の 2、3 回目
   （7/100、39/100）、最終レコードは `flaky-output`（並列の計算の合計を出力するジョブ）。`match`：00017 が `match` を残して受理、
   00005 は compile-error、00012 は leak。
   読み：回ごとの受理ジョブ：stage1 の写しを除いたもの 01 06 08 11 13 14 15 17 19、stage1-copy 05 08 09 11 13 17 19、
   stage1-copy2 04 11 13 14 16 18、stage1-unit 03 04 06 07 13 15 16 17。4 回とも受理されたのは 13 だけ。20 ジョブ中 16 件は
   一度は受理され、02、10、12、20 は一度も受理されない。8 はまだ 9 に届かないが、同じジョブで 9、7、6、8 件とばらつくので、
   9/20 との差は揺れの範囲。写しの修復：門付きの 3 回で、写したジョブ 3 件のうち直ったものは 0。
   **写しは修復せず落とす（利用者：「写しは修復せず落とす」、2026-12-16。未コミット）**：`copy` になったジョブは修復依頼を
   送らずに終える（門を付けた 3 回の実行で、修復で写しがレコードになったことは一度もない。`stage1-unit` の 00018 は 4 回とも
   同じ写し（1.000）を返し、3 回の呼び出しが無駄になった）。`GEN_COPY_REPAIR=1` で `copy-repair-text` による修復に戻せる。
   レコードには `generator.copy_repair`、`family` は `copy check on (Jaccard >= 0.5), no repair`（または `, repaired`）を出す。
   GEN-COPY-010/011 を追加し、005/009 は `GEN_COPY_REPAIR=1` で流す。`tests/gen/run.sh` はすべて通る。
   **固定の例で試行（利用者：「固定の例で試行」、2026-12-16。Claude、ローカル）**：`data/mistral/runs/stage1-static`（git の
   対象外）。ジョブは `stage1` のもの。**`GEN_FEWSHOT_POOL` は設定しない**：全ジョブに家族の固定ファイル
   `fewshot-spec-v4.jsonl` の Unleashed の 3 例（pilot3 00008、pilot2 00013、pilot3 00019。Mistral Large 3）を見せる。
   `pilot-devstral-hint` と同じ例の条件。ほかは `48e4150` の `stage1-unit` と同じ（`family`：`few-shot pool -`、
   `copy check on (Jaccard >= 0.5), no repair`）。01:40〜02:11、31 分。

   | | stage1 | stage1-copy | stage1-copy2 | stage1-unit | stage1-static |
   |---|---|---|---|---|---|
   | 例 | プール k=2 | プール k=2 | プール k=2 | プール k=2 | **固定 3 例** |
   | 写しの門 / 写しのとき | なし | 一般の修復 | 専用の修復 | 専用の修復 | **修復なし** |
   | 受理（写しを除く） | 9（12 − 3） | 7 | 6 | 8 | **8** |
   | 呼び出し、受理 1 件あたり | 56、6.2 | 71、10.1 | 71、11.8 | 69、8.6 | 67、**8.4** |
   | 実時間、受理 1 件あたり | 34 分、3.8 | 62 分、8.9 | 41 分、6.8 | 44 分、5.4 | 31 分、**3.9** |
   | `copy`（試行） | （門なしで 3） | 7 | 3 | 4 | **1** |
   | 最終の受理と見せた例の最大 | 1.000 | 0.086 | 0.280 | 0.415 | **0.155** |
   | rawpaco の指摘 | 0 | 0 | 0 | 0 | 0 |
   | flaky-output 試行 / 最終 | 1 / 0 | 1 / 0 | 0 / 0 | 2 / 1 | 2 / 0 |
   | 原本と無関係な fix レコード | 3 件中 1 | 2 件中 1 | 3 件中 0 | 5 件中 0 | **5 件中 0** |
   | 初回がコンパイルエラー | 12 | 12 | 16 | 14 | 16 |

   （stage1 の 6.2 は別物 9 件で割った値。写し 3 件を含めると 4.7。）最終の判定：accepted 8、compile-error 7、wrong-output 2、
   run-error 1、timeout 1、copy 1。log：compile-error 39、wrong-output 9、accepted 8、run-error 4、flaky-output 2、timeout 2、
   leak 2、copy 1。ヒント 4 回。**`copy`**：00013（geometry、`ja`）の 0 回目、固定の例 2（`work/gen/pilot2:unleashed-00013`、
   前のパイロットの同じ id のジョブ）に対して 0.974。ジョブはそこで終わった。受理されたジョブ：01 02 04 08 09 12 15 18。
   **02 と 12 は初めて受理**（プールの 4 回では一度も受理されていない）。flaky-output：00004（2 回目、3/100）と 00008（0 回目、
   3/100）、どちらも後で受理。fix レコードは 0.552〜0.940。`match`：残ったものなし（00005 は run-error、00017 は compile-error。
   00012 は `match` を外して受理）。unit ジョブ：00019 と 00020 は compile-error。`pilot-devstral-hint`（9/20、同じ固定の
   3 例と data-spec のヒント 4 つ）との違い：あちらにはリーク検査、rawpaco、繰り返し実行（flaky-output）、写しの門、
   `match` のヒントがなく、unit の判定も古いまま。
   8.20 の判定の材料：いまの門で、固定の例は 8 件、プールの 4 回は 9（門の前で写し 3 件を除く）、7、6、8 件。プールは固定の
   例より良くならず、写しを生み（1 回あたり試行 3〜4 回、固定は 1 回）、受理 1 件あたりの呼び出しも同じかそれ以上。1 回 20
   ジョブでは 6〜9 の差は分けられず、どちらかが揺れを超えて悪いとは言えない。
   **fix レコードの検査（利用者：「検査を足す」、2026-12-16。コミット 1572178）**：`fix` レコードは、壊れた原本と受理された回答が
   関係しているときだけ書く。写しの門と同じ 5-gram Jaccard が `GEN_FIX_MIN`（既定 0.1）以上。段階 1 の 5 回の fix 18 件では、
   無関係な 2 件が 0.023（`stage1` 00010-fix）と 0.005（`stage1-copy` 00013-fix）、関係のある 16 件は 0.314〜0.973。受理
   レコードには `generator.fix_similarity` と `generator.fix_written`、`family` は `fix check: Jaccard >= 0.1` を出す。
   GEN-FIX-001〜007（`tests/gen/fix_test.bb`）、`tests/gen/run.sh` はすべて通る。確かめていないこと：受理レコード自体が
   ジョブに沿っているか（stage1-copy の 00013 は geometry のジョブに GCD のプログラムで答えた）。
6. **段階 2**：Unleashed の本番。v1 の枠（fix 以外 900 件、8.16 の課題の種類と話題の枠、fix は 15 % に削る）を、**固定の例**
   （2026-12-16 の決定：`GEN_FEWSHOT_POOL` は設定せず、家族の `fewshot-spec-v4.jsonl`）、修復なしの写しの門、rawpaco、
   leak check、2 並列で。`stage1-static`（8/20 = 40 %、受理 1 件あたり 8.4 回、実時間 3.9 分）からの見積もり：約 2 250
   ジョブ、**約 60 時間**。unit 判定の修正後でいちばん遅かった率（5.5 分、`stage1-unit`）なら約 80 時間。fix レコードの検査は入って
   いる（`GEN_FIX_MIN` 0.1、2026-12-16 の決定）。fix レコードは実行後に 15 % に削る。
   先に利用者が `qwen-pascal-lora.service` を止める。
   **開始（利用者「段階 2 に進んで」、2026-12-16 03:39、Claude、ローカル）**：`data/mistral/runs/stage2`（git 外）、
   `plan unleashed=3000` シード 2（write 1950、extend 450、convert 300、unit 300）、`work/stage2-run.sh`：
   `run ... "" 2 900`（MAX なし、2 並列、TARGET 900）、rawpaco、固定の例。3 ジョブ後、ジョブ 00004 で Ollama が
   `HTTP 500 {"error":"prediction aborted, token repeat limit reached"}`（devstral の繰り返し）を返し、gen.bb は
   Ollama の失敗すべてと同じく実行を止めた（終了コード 4、`work/stage2-run-1.out`）。**モデルの打ち切り（利用者「直して
   再開」）**：この応答はそのジョブの結果 `model-abort`（detail は本文）とし、修復なしで実行を続ける。ほかの Ollama の
   失敗は従来どおり止める。GEN-ABORT-001〜003（`tests/gen/abort_test.bb`、001 と 002 は修正前に失敗）、
   `tests/gen/run.sh` はすべて通る。03:46 に再開（00004 はやり直して compile-error）、最初の確認で 9 ジョブ中 3 件受理、
   rawpaco の検出なし。実行中、`bb gen/gen.bb stats data/mistral/runs/stage2`。
   **09:11 の途中経過**：202 ジョブ、受理 73 件（36 %）、fix レコード 44 件（fix の検査で落ちたものなし）、受理 1 件あたり
   9.6 回・約 4.5 分（900 件で約 67 時間）、rawpaco の検出なし、model-abort なし。種類別の歩留まり：write 42 %、
   extend 33 %、convert と unit 20 %。`quota` は convert と unit が 300 ジョブで約 60/105 に終わると見込んだ。
   **convert と unit のジョブ追加（利用者「convert と unit のジョブを足す」）**：`plan-more unleashed=800 ... 3
   convert,unit` で convert 400 件と unit 400 件を追加（`unleashed-03001`〜`03800`、計 3 800 ジョブ、追加前の一覧は
   `work/stage2-jobs-3000.edn`）。追加後の `quota` はどの種類も枠に届く見込み（convert と unit は 21 % で 150）。実行中の
   `run` は jobs.edn を起動時にしか読まないが、止めていない（新しいジョブはどのみち最後）。`work/stage2-chain.sh` が終わりを
   待ち、終了コード 0 なら `work/stage2-run.sh` をもう一度起動する（出力は `work/stage2-run-2.out`、そうでなければ同じ
   ファイルに再起動しなかった旨を書く）。
   **15:32 の途中経過**：435 ジョブ、受理 155 件（36 %）、fix レコード 83 件、受理 1 件あたり約 4.6 分。話題別の受理は
   text-report 2（16 ジョブ中 2、12.5 %）、records 4（17 中 4）から floating 13 まで。
   **弱い話題を先に（利用者「text-report と records のジョブを足す」「先頭に入れる機能」）**：末尾に足したジョブは約 3 400
   件の後、課題の種類の枠がほぼ埋まってから回る。`plan-more` に `GEN_PLAN_FIRST=1` を足し、新しいジョブを古いジョブの前に
   書く（未設定・空・0 は末尾、ほかの値は終了コード 2）。GEN-PLAN-006〜009（`tests/gen/plan_test.bb`、コードの前は失敗）、
   `tests/gen/run.sh` はすべて通る。`GEN_PLAN_FIRST=1 plan-more unleashed=300 ... 4 - - text-report,text-report,records`
   で text-report 200 件、records 100 件（`unleashed-03801`〜`04100`、種類は既定の配分、計 4 100 ジョブ、追加前の一覧は
   `work/stage2-jobs-3800.edn`）。実行と再起動の見張りを止め（処理中の 2 ジョブは失われた。raw.jsonl は 522 行ですべて
   正しい。それまでの出力は `work/stage2-run-1b.out`）、15:40 に再開。最初のジョブは 03801〜03804。
   **23:25 の途中経過**：692 ジョブ、受理 212 件（31 %）、fix レコード 114 件、受理 1 件あたり 11.6 回、rawpaco の検出なし、
   model-abort なし。話題のジョブ（15:40 以降 253 ジョブ、受理 57 件、受理 1 件あたり約 8 分）：text-report 169 中 29（17 %）、
   records 84 中 27（32 %）。話題別の受理は 6（errors、functional、games）から 31（records、text-report）。extend の
   歩留まりは 35 % から 26 % に下がり、`quota` は extend 131/158、約 102 ジョブ不足と見込んだ。
   **extend のジョブ追加（利用者「extend のジョブを足してください」）**：`plan-more unleashed=200 ... 5 extend` で extend
   200 件を末尾に追加（`unleashed-04101`〜`04300`、計 4 300 ジョブ、追加前の一覧は `work/stage2-jobs-4100.edn`）。追加後の
   `quota` は extend 184/158。先頭でなく末尾：extend だけなので枠が開いている間は回る。実行は止めず、`work/stage2-chain.sh`
   が bb PID 213761 の終わりを待ち、終了コード 0 なら一度だけ再起動する（`work/stage2-run-2.out`）。渡すのは bb の PID：
   `pgrep -f "gen.bb run"` は起動したシェルにも当たる。
   **2026-12-17 07:16 の途中経過**：話題のジョブ 300 件は終了（受理 64 件、21 %）。01:30 ごろから元の一覧に戻った（00439 より後
   246 ジョブ、受理 90 件、37 %、受理 1 件あたり約 4 分）。全体は 985 ジョブ、受理 310 件（31 %）、fix レコード 161 件（fix の
   検査で落ちたものなし）、呼び出し 3 464 回、rawpaco の検出なし、model-abort なし。`quota`：write 214/532（見込み 715）、
   extend 42/158（199）、convert 34/105（253）、unit 20/105（149）で、どの種類も枠に届く見込み。話題別の受理は games と
   dates の 8 から records の 42 まで。この率で残り約 40 時間（終わりは 2026-12-18 23 時ごろ）。`stats` の呼び出し 5 回と
   6 回のジョブは 00440 と 00441 で、15:40 に止めたとき処理中だった。止める前の呼び出しが log.jsonl に残っている。
   **2026-12-18 00:37 の途中経過**：1 573 ジョブ、受理 516 件（33 %）、fix レコード 272 件（落ちたものなし）、呼び出し 5 515 回、
   rawpaco の検出なし、model-abort なし。07:16 から 17 時間 21 分で 206 件受理、受理 1 件あたり約 5.1 分。`quota`：write
   359/532（見込み 750）、extend 67/158（199）、convert 56/105（262）、unit 34/105（159）。話題別の受理は parsing の 17 から
   records の 54（上限 60）まで。1 ジョブが `no-program` で終わった（00697：Pascal のブロックのない返答。gen.bb に元からある
   結果）。残り約 32 時間（終わりは 2026-12-19 8〜9 時ごろ）。
   **2026-12-18 03:28 の途中経過**：1 680 ジョブ、受理 545 件（32 %）、fix レコード 284 件（落ちたものなし）、rawpaco の検出
   なし、model-abort なし。00:37 から約 2 時間 50 分で 29 件受理（受理 1 件あたり約 5.9 分）。`quota`：write 379/532（見込み
   744）、extend 69/158（190）、convert 59/105（256）、unit 38/105（165）。話題別の受理は functional の 18 から records の
   57（上限 60 まであと 3）まで。残り 355 件、30〜35 時間（終わりは 2026-12-19 9〜14 時ごろ）。
   **2026-12-18 08:43 の途中経過**：1 875 ジョブ、受理 619 件（33 %）、fix レコード 320 件、rawpaco の検出なし、model-abort
   なし。03:28 から約 5 時間 15 分で 74 件受理（受理 1 件あたり約 4.3 分）。`quota`：write 424/532（見込み 727）、extend
   80/158（190）、convert 70/105（257）、unit 45/105（169）。records は話題の上限に達し（61 件。60 件に達したとき処理中
   だったジョブも受理された）、以後 records のジョブは渡されない。少ない話題は dates 20、functional 22、games 23、parsing
   23。残り 281 件、約 20 時間（終わりは 2026-12-19 5 時ごろ）。
   **2026-12-18 13:17 の途中経過**：2 063 ジョブ、受理 690 件（33 %）、fix レコード 346 件、rawpaco の検出なし、model-abort
   なし。08:43 から約 4 時間 34 分で 71 件受理（受理 1 件あたり約 3.9 分）。`quota`：write 469/532（見込み 730）、extend
   92/158（199）、convert 79/105（264）、unit 50/105（171）。少ない話題は games 24、dates 27、parsing 27、functional 28。
   残り 210 件、約 14 時間（終わりは 2026-12-19 3 時ごろ）。write が先に枠を埋めそうで、その後は受理率の低い extend と unit
   が中心になるため、終わりは朝にずれ込むかもしれない。
   **2026-12-18 21:10 の途中経過**：2 348 ジョブ、受理 796 件（34 %）、fix レコード 392 件、rawpaco の検出なし、model-abort
   なし。13:17 から約 7 時間 54 分で 106 件受理（受理 1 件あたり約 4.5 分）。write は枠が埋まり（532/532）、以後ジョブは渡され
   ない。convert 99/105（見込み 288）、extend 107/158（200）、unit 58/105（173）。少ない話題は games 27、dates 32、functional
   34。numbers 57、floating 56、errors 55 は上限に近い。残り 104 件はほぼ extend と unit で、約 370 ジョブ、1 ジョブ約 1.7 分で
   約 10 時間（終わりは 2026-12-19 7〜8 時ごろ）。
   **2026-12-19 01:03 の途中経過**：2 474 ジョブ、受理 831 件（34 %）、fix レコード 399 件、rawpaco の検出なし、model-abort
   なし。21:10 から約 3 時間 53 分で 126 ジョブ、35 件受理（受理 1 件あたり約 6.7 分。extend と unit だけになり遅くなった）。
   write 532/532 と convert 106/105 は枠が埋まった（1 件超えは枠が埋まったとき処理中だったジョブ）。extend 126/158、unit
   67/105。records 61、floating 60、numbers 60 は話題の上限に達した。少ない話題は games 29、dates 34、objects 37、functional
   37。実行中の run は extend の 200 ジョブ追加前に jobs.edn を読んだので、extend は 73 ジョブしかない（30 % で約 22 件、32 件に
   足りない）。unit は 449 ジョブ（足りる）。渡せるジョブがなくなると exit 0 で終わり、見張りが再起動して追加した extend
   （04101〜）で残り 10 件ほどを埋める（gen.bb の `run` と work/stage2-chain.sh で確認）。約 265 ジョブ、1 ジョブ約 1.85 分
   （終わりは 2026-12-19 9〜10 時ごろ）。
   **2026-12-19 07:36 の途中経過**：15:40 開始の run は 2026-12-19 06:32 に exit 0 で終わり（「open: unleashed extend 141/158
   (no job left that could fill it)」）、見張りが 06:32 に再起動した（bb PID 3930787、出力 work/stage2-run-2.out）。追加した
   extend のジョブを処理中。2 660 ジョブ、受理 890 件（33 %）、fix レコード 413 件、rawpaco の検出なし、model-abort なし。
   write 532/532、convert 106/105、unit 105/105 は枠が埋まった。extend 147/158（残りジョブ 108）。上限に達した話題は records
   61、strings・errors・floating・numbers・containers 60。少ない話題は games 32、dates 39、matrices 40、functional 40。残り
   10 件、約 37 ジョブ（終わりは 2026-12-19 8 時半〜9 時ごろ）。見張りは run と一緒に終わる。
   **段階 2 は 2026-12-19 09:53 に終了**（exit 0、work/stage2-run-2.out）：2 718 ジョブ、受理 902 件（33 %）、fix レコード 420
   件、呼び出し 9 459 回（入力 9 623 万、出力 589 万トークン）、rawpaco の検出なし、model-abort なし。write 532/532、extend
   159/158、convert 106/105、unit 105/105（1 件超えは枠が埋まったとき処理中だったジョブ）。失敗は compile-error 1 228、
   wrong-output 260、run-error 139、timeout 86、leak 55、copy 24、flaky-output 12、no-sections 11、no-program 1。話題別は
   games 32 から records 61 まで。
   **50 件以下の話題の補充（ユーザー：「50件以下の話題のジョブを足す」、2026-12-19）**：games 32、dates 39、matrices 41、
   functional 42、algorithms 44、objects 45、parsing 46、simulation 48、generics 48（50 件まで 65 件不足）。どれも未実行の
   ジョブが 77〜91 件あるので、受理率の低い games（24 %）と dates だけ足した：`plan-more unleashed=70 ... 6 <種類> - games`
   と `unleashed=20 ... 7 <種類> - dates`（04301〜04390。種類は write 10、extend 3、convert 2、unit 2 の順で 50:15:10:10
   の割合。追加前は work/stage2-jobs-4300.edn）。実行は work/stage2-topup.sh（出力 work/stage2-run-3.out、15:07 開始、bb PID
   204779）。gen.bb は変えていない：TARGET 1000 は種類の枠を開けるだけで、`GEN_TOPIC_SLACK=0.899` で話題の上限を
   ceil(0.899 × 1000 ÷ 18) = 50 にしたので、ジョブが渡るのはこの 9 話題だけ、増えるのは最大 65 件（受理は最大約 967 件）。
   約 220 ジョブ、終わりは 22 時ごろの見込み。その後：fix レコードを 15 % に減らす、Next 7。
   **補充は 2026-12-19 20:50 に終了**（exit 0）：194 ジョブ、受理 67 件。9 話題すべて 50 件に達した（dates と simulation は 51：
   処理中だったジョブ）。段階 2 全体で 2 912 ジョブ、受理 969 件（33 %）、fix レコード 453 件、話題別は 50〜61 件。種類別は
   write 591、extend 159、convert 113、unit 106。増えた 67 件のうち 59 件が write で、write の割合は 59 % から 61 % になった。
   `quota ... 1000` の「SHORT」は枠を開けるためだけの TARGET によるもの。生成は終わり、次は fix レコードを 15 % に減らし、
   Next 7 へ。
7. `qlora_dataset` で `data/mistral/dataset-v1/` へ、カード、Hugging Face の config `unleashed`（push は利用者）。
   **2026-12-20 完了（ユーザー：「fixを減らす」「Next 7 に進む」「修正して整える」。Claude、ローカル）**。スクリプトと途中の
   ファイルは `work/mistral-dataset-v1/`（git の対象外）。
   - `prep.bb`：段階 2 の受理レコードを行ごとそのまま写し、`exclude-flaky.tsv` の 7 件とその fix レコードを外す。fix は tch-fpc の
     v1（`samples/qwen-lora/work/dataset-v1/prep.bb`）と同じく、MD5("v1fix:"id) の順で round(0.15/0.85 × fix 以外) 件残す：fix 以外
     962 件、fix は 449 件中 170 件、計 1 132 行（`raw.jsonl`）。
   - **features の不具合**（1 回目の構築で発見）：データセットの 51 件で、`features` の ID の後に `` ``` ``（49 件）、フェンス内の
     行（`unleashed-03206`）、`### lint` のブロック（`unleashed-00305`）が入っていた。devstral が ID をフェンスで囲んだり続けて
     書いたりし、`parse-features` がすべて取り込んでいた。`cut-features`（gen/fewshot.bb：最初の ID の前のフェンスは飛ばし、ID の
     後の最初のフェンスか `#` の項目で終える）を `parse-features` から使うように直し、既存のレコード用にコマンド
     `gen.bb clean-features IN OUT` を足した（変わらない行はバイト単位でそのまま、変わる行は一番外の `features` だけが違うことを
     読み直して確認）。GEN-FS-023〜026（ケース表が先、直す前は失敗）。`tests/gen/run.sh` は全部通る（fewshot 26 件、150 の検査）。
     run の raw.jsonl は変えていない。構築の入力は `raw-clean.jsonl`（1 132 行中 52 行を整えた）。
   - **出力が変わるレコード**（2 回の構築で発見）：`unleashed-00347` と `-02258` は `Randomize` の後のサイコロの結果を表示する
     （一方の構築で wrong-output、もう一方で受理）。`-03965` も同様（2 回とも偶然受理）。`-02704` は一方だけ flaky-output、
     `-00664`、`-01780`、`-02535` は両方で flaky。この 7 件が `exclude-flaky.tsv`（v1 の同名ファイルと同じ扱い）。3 回目の構築で
     検証により落ちたのは、毎回 wrong-output の 3 件（00377、02638、03061）だけ。timeout なし。
   - `run.sh`：`qlora_dataset --spec-version spec-v5 --eval eval-pascal.jsonl`（`eval/tasks.jsonl` の先頭 200 行。v1 の
     eval-pascal.jsonl とバイト単位で同じ）、スキルの 6 ディレクトリを `--leak-dir`、`--seed 1`。CPU 1 コアで約 47 分、GPU なし。
     1 132 件中 1 111 件を受理（train 1 055、valid 56。98.1 %）：write 549/29、extend 149/8、fix 161/9、convert 98/5、unit 98/5。
     落ちたのは近似重複 14、検証 3、方言 2（objfpc）、重複 1、評価との重なり 1。fix 以外の話題別は 44（games）〜60。
     `unleashed-01106-fix` は元のレコードが近似重複で落ちたが残った。
   - `make-docs.bb`（数字はすべてファイルから計算）：`out/` の train、valid、manifest を `data/mistral/dataset-v1/` に写し、
     `card.md`（生成モデル、few-shot、ヒントと書いた人、検査、枠、除外、features の整理、話題別・機能別の件数を書いた見出し部分と、
     構築ツールのカード）を書く。`work/hf/pascal-dialects-sft-mistral-v1/` を用意（config `unleashed` の README、v1 のリポジトリから
     写した LICENSE と `.gitattributes`、`data/unleashed/`）。`data/mistral/family.edn` の `:data-sets ["dataset-v1"]`。
     `check-family data/mistral/dataset-v1` は 0 件。
   - 変えていないこと：`unleashed.dynarray` と `unleashed.record`（各 1 件）は形は正しいが dialects.md にない ID で、モデルの申告として
     残した。108 件はジョブが求めた機能をすべては挙げていない（検査していない）。
   - **利用者の作業**：Hugging Face に `datasets/Tankoha/pascal-dialects-sft-mistral-v1` を作り、README を読んで、フォルダを push する。
   - **2026-12-20 公開（利用者）**：利用者がリポジトリを作り、クローン `work/hf/repo-mistral-v1` から push した（用意したフォルダを
     リポジトリの最初のコミットの上に写した。jsonl の 3 ファイルは LFS、`.gitattributes` は HF のものに v1 と同じ `*.gguf` と
     `*.jsonl` を足したもの）。Hugging Face の `main` は `ede083b`（「Add config unleashed: 1,111 Unleashed Pascal samples by
     devstral-small-2」）で、`git ls-remote` で確認した。config `unleashed`：train 1 055、validation 56。既定の config はまだない
     （全方言がそろったら `all`、DESIGN 8.20）。
8. **Oxygene**（ユーザー：「次は Oxygene に進む」、2026-12-20。Claude、ローカル）。次の方言に Oxygene を選び（質問 1）、
   試行は devstral だけ（「devstral だけ」。DESIGN 8.20 の Large 3 との比較はしない）。
   - ホストの確認：`qlora_verify --dialect oxygene` は few-shot の例 `oxygene-00004` を受理、1 件約 13 秒。gen.bb は Oxygene の
     検証を 1 件ずつ行う（`oxy-lock`）ので、2 ワーカーでも検証は速くならない。family の few-shot ファイルの Oxygene の例は 2 件
     （Mistral Large 3）。リーク検査と rawpaco は Oxygene には使えない。
   - **試行 1** `data/mistral/runs/oxy-pilot`（`plan oxygene=20` シード 1、`work/oxy-pilot-run.sh`、03:55〜04:27）：受理 6/20
     （30 %）と fix 3、呼び出し 67 回（受理 1 件あたり 11.2）、1 回 53 秒。最終結果は compile-error 7、wrong-output 6、copy 1。
     extend 0/3、unit 0/2。
   - **見つけた不具合（ユーザー：「失敗を調べる」）**：wrong-output の修復依頼に実際の出力が一度も入らなかった（15 回中 0 回）。
     `actual-output` が Oxygene のプログラムをビルドし直して実行する際、T25 のランタイムの版の固定をしていないため、実行が
     exit 150 で終わる（ビルドは .NET 10.0.16 を指定、flatpak は 10.0.15。BUG-012 と同じ原因）。修正（ユーザー：「両方して
     再試行」）：`gen/oxygene.bb` の `pin-runtime-config`（`"version": "A.B.C"` をすべて `A.B.0` に。`PinRuntimeConfig` と
     同じ）を、実行前の `Bin/Ex.runtimeconfig.json` に当てる。
   - **ヒント 3 つ**を `data/mistral/family.edn` の `:hints "oxygene"` に追加（Claude が仕様として書いた。どれも Elements 14 で
     確認：`work/tmp.oxyprobe.*` で、誤った形がそのメッセージを出し、ヒントの形が受理される）：`got binary integer number`
     （`%` は 2 進数の書き始め、`mod` を使う）、`-> expected but => found`（ラムダは `x -> x * 2`）、`Unknown identifier "Sqrt"`
     などの数学関数（`Math.Sqrt(x)` など）。`family` の表示は `repair hints oxygene 10, unleashed 5`。カードの注記も更新。
   - テスト：`tests/gen/cases/oxygene.cases.md` の GEN-OXY-001〜006（ケース表が先、直す前は 10 の検査が失敗）、
     `oxygene_test.bb`（GEN-OXY-003 は偽の Ollama と本物の検証器・flatpak で、実際の出力 `0\n` が修復依頼に入ることを確認。
     ないときは飛ばす）。`tests/gen/run.sh` は全部通る。
   - **試行 2** `oxy-pilot2`（同じ 20 ジョブ、04:59〜05:53）：受理 7/20（35 %）と fix 4、呼び出し 68 回。wrong-output の修復には
     すべて実際の出力が入り（3/3）、最終 wrong-output はなし。ヒントは 12 回出たが、11 ジョブがコンパイルエラーで終わった
     （直すと次のエラーが出る。4 ジョブは同じエラーを 4 回くり返し、1 ジョブは no-sections を 4 回）。出力トークンは 3.9 万から
     7 万に増えた。
   - 2 回の試行（40 件）：unit 0/4、`oxygene.linq` 0/8、`oxygene.loop` 0/6、`collections` 1/6、`generic` 1/6、`lambda` 5/8。
     話題 state と simulation は 0/4。2 回とも受理は 3 ジョブだけ、7 ジョブは回によって結果が変わった。1 ジョブは課題文自体が
     利用者の入力を求めていた（`oxygene-00004`、Nim）。
   - 見積もり：devstral だけなら約 2 800 ジョブ、**約 125 時間**。Large 3（段階 0：46 %、受理 1 件あたり 7.1 回、1 回 $0.0065 と
     4 秒）なら約 $40〜60、1〜1.5 日（Oxygene の検証が直列なのが上限）。
   - **決定（ユーザー、2026-12-20）：devstral で作り始め、残った苦手な枠を Mistral Large 3 に出す。** 06:04 開始：
     `data/mistral/runs/oxy-stage2`、`plan oxygene=3000` シード 2（write 1950、extend 450、convert 300、unit 300）、
     `work/oxy-stage2-run.sh`（`run ... "" 2 900`、出力 `work/oxy-stage2-run.out`）、bb PID 1513649。
     `qwen-pascal-lora.service` は停止中。引き継ぎは write の枠が埋まり主に苦手な枠が残ったとき：PID で実行を止め、空いた枠の
     ジョブを `GEN_PLAN_FIRST=1 plan-more` で足し、同じ OUT で `GEN_MODEL=mistral.mistral-large-3-675b-instruct` を指定して
     起動し直す（Bedrock。セッション切れは exit 4 で止まり、再起動で続きから）。レコードは生成モデルを持つので、カードで
     モデルごとに数えられる。
   - **途中経過 2026-12-20 12:04**（開始から 6 時間）：198 ジョブ、受理 78（39 %、試行の 30〜35 % より高い）、fix レコード 43、
     リクエスト 673（受理 1 件あたり 8.6 回。入力 6.6 M、出力 0.45 M トークン）。失敗：compile-error 98、wrong-output 16、
     run-error 2、copy 2、no-sections 1、timeout 1。`quota ... 900`：write 49/532（収率 38 %、見込み 735）、extend 11/158
     （37 %、165）、convert 8/105（40 %、120）、unit 10/105（56 %、167）で、どの種類も枠に届く見込み。ジョブの機能別
     （受理/ジョブ、fix 以外）：低いのは event 5/33 と collections 7/33、loop 11/32、linq 13/33、高いのは interpolation 19/33。
     試行で 0 だった unit・linq・loop も受理されている。話題別の受理は algorithms・games・matrices の 1 から containers・
     generics の 8 まで。1 時間に約 33 ジョブ・約 13 件受理（受理 1 件あたり約 4.6 分）：残り 822 件で約 63 時間（終了は
     2026-12-23 03:00 ごろ）、試行からの見積もりの半分。苦手な枠ばかり残ると終盤は遅れうる。
   - **途中経過 2026-12-20 20:13**：481 ジョブ、受理 203（42 %）、fix レコード 119、リクエスト 1 615（受理 1 件あたり 8.0 回。
     入力 15.8 M、出力 1.07 M トークン）。失敗：compile-error 219、wrong-output 43、run-error 7、copy 4、timeout 3、
     no-sections 1、no-program 1。12:04 から 8 時間 9 分で 283 ジョブ、受理 125（44 %、受理 1 件あたり約 3.9 分）。
     `quota ... 900`：write 129/532（収率 41 %、見込み 804）、extend 33/158（46 %、206）、convert 19/105（40 %、119）、
     unit 22/105（46 %、138）で、どの種類も枠に届く見込み。試行で 0/4 だった unit も extend 並みの収率。ジョブの機能別
     （fix 以外）：最低は event 21/80（26 %）、collections 27/80、linq 32/80、loop 37/80、最高は interpolation 49/80（61 %）で、
     今のところ取り残された枠はない。話題別の受理は matrices 3、games 4、text-report 5 から containers 26 まで。残り 697 件、
     約 46〜48 時間（終了は 2026-12-22 18:00〜20:00 ごろ）。
   - **途中経過 2026-12-21 01:45**：654 ジョブ、受理 266（41 %）、fix レコード 157、リクエスト 2 207（受理 1 件あたり 8.3 回。
     入力 21.7 M、出力 1.48 M トークン）。失敗：compile-error 298、wrong-output 66、run-error 11、copy 6、timeout 4、
     no-sections 2、no-program 1。20:13 から 5 時間 33 分で 173 ジョブ、受理 63（36 %、受理 1 件あたり約 5.3 分で遅くなった。
     原因は未調査）。`quota ... 900`：write 176/532（収率 41 %、見込み 800）、extend 37/158（38 %、172）、convert 24/105
     （38 %、113）、unit 29/105（45 %、136）で、どの種類もまだ枠に届く見込み。ジョブの機能別（fix 以外）：event 24/109
     （22 %）、collections 32/109（29 %）、他は 39〜43 %、class 51 %、interpolation 58 %。話題別の受理は matrices 3、games 5、
     text-report 9 から containers 31 まで。**弱い話題**：matrices は 38 ジョブで 3（8 %、compile-error 28）、games は 30 ジョブで
     5（17 %）。jobs.edn の 170 と 161 ジョブでは最後に約 13 と 27 の見込み。Unleashed は最後に 50 未満の話題を補充した。
     Oxygene では matrices が Large 3 に回す第一候補。残り 634 件、約 47〜56 時間（終了は 2026-12-23 01:00〜10:00 ごろ）。
   - **Oxygene と Unleashed の比較**（ユーザーの質問「devstral は Unleashed より Oxygene が得意？」、2026-12-21。Oxygene 707
     ジョブの時点）：fix 以外のジョブの受理を、受理レコードの `generator.repair_attempts` で分けた。

     | | Unleashed 段階 2（補充込み） | Oxygene 段階 2（途中） |
     |---|---|---|
     | 受理 | 969/2 912（33 %） | 291/707（41 %） |
     | 修正なしで受理 | ジョブの 8 % | 8 % |
     | 修正 1 回で受理 | 8 % | 13 % |
     | 修正 2 回で受理 | 10 % | 10 % |
     | 修正 3 回で受理 | 7 % | 9 % |
     | 受理 1 件あたりのリクエスト | 10.5（10 135/969） | 8.3（01:45） |

     1 回目に通る割合は同じで、差は修正、特に 1 回目の修正から来ている。種類別では Unleashed が write 42 %、convert と
     unit が約 20 %、Oxygene はどの種類も 38〜45 %。考えられる原因（どれも未検証）：Elements のコンパイラのメッセージは
     直し方まで書くことが多い（`-> expected but => found`）、修正のヒントが 10 個対 5 個、wrong-output の修正に実際の出力、
     few-shot が Large 3 製。検査は同じではない（Oxygene はリーク検査と rawpaco なし。ただし Unleashed でそれに落ちたのは
     leak 55、rawpaco 0）。Oxygene のビルダーでの落ち方はまだ不明。試行では逆だった（Unleashed 段階 1 static 40 %、
     Oxygene 30〜35 %、各 20 ジョブ）。原因を切り分けるにはヒントなしの実行などが要る。
   - **途中経過 2026-12-21 08:43**：882 ジョブ、受理 364（41 %）、fix レコード 213、リクエスト 2 964（受理 1 件あたり 8.1 回。
     入力 29.1 M、出力 2.0 M トークン）。失敗：compile-error 402、wrong-output 84、run-error 16、copy 6、timeout 6、
     no-sections 3、no-program 1。01:45 から 6 時間 57 分で 228 ジョブ、受理 98（43 %、受理 1 件あたり約 4.3 分で、夜の 5.3 分
     から戻った）。`quota ... 900`：write 240/532（収率 42 %、見込み 815）、extend 52/158（39 %、177）、convert 32/105
     （36 %、109、余裕は少ない）、unit 40/105（45 %、136）。ジョブの機能別（fix 以外）：event 33/147（22 %）、collections
     45/147（30 %）、他は 40〜42 %、class 51 %、interpolation 59 %。話題別の受理は matrices 5、games 6、dates 11（12:04 は 3）、
     text-report 12 から containers 37 まで。まだ弱いのは matrices（56 ジョブで 5、9 %）と games（44 ジョブで 6、14 %）で、
     最後に約 15 と 22 の見込み。残り 536 件、約 38〜39 時間（終了は 2026-12-22 22:00〜24:00 ごろ）。
   - **途中経過 2026-12-21 23:13**：1 329 ジョブ、受理 516（39 %）、fix レコード 294、リクエスト 4 500（受理 1 件あたり 8.7 回。
     入力 44.3 M、出力 3.1 M トークン）。失敗：compile-error 623、wrong-output 138、run-error 26、copy 9、timeout 9、
     no-sections 6、no-program 2。08:43 から 14 時間 30 分で 447 ジョブ、受理 152（34 %、受理 1 件あたり約 5.7 分）：ジョブの
     速さは同じ（1 時間に約 31）で、収率が下がった。150 ジョブごとの収率（fix 以外）：41、42、41、37、43、39、35、34、34 %。
     900 ジョブ目あたりからの低下は未調査（ジョブの並びのせいかは推測で、確かめていない）。`quota ... 900`：write 335/532
     （収率 39 %、見込み 753）、extend 75/158（38 %、170、いちばん余裕が少ない）、convert 51/105（39 %、116）、unit 55/105
     （42 %、125）。ジョブの機能別（fix 以外）：event 47/221（21 %）、collections 66/221（29 %）、linq 82/222（36 %）、class 46 %、
     interpolation 53 %。どの機能も 08:43 より少し低い。話題別の受理は matrices 7、games 15、dates・simulation・text-report 18
     から containers 48 まで。matrices は 78 ジョブで 7（9 %、最後に約 15）、games は 75 ジョブで 15（20 %、持ち直し）。
     `qwen-pascal-lora.service` は停止中。残り 384 件、約 31〜37 時間（終了は 2026-12-23 06:00〜12:00 ごろ）。
   - **専用の systemd unit に移動（ユーザー：「別unitに移して」、2026-12-21 23:17。Claude、ローカル）**：実行は Claude
     デスクトップアプリの scope（`app-com.anthropic.Claude-91876.scope`、KillMode control-group）の中にあり、アプリの更新で
     止まりえた。bb PID 1513649 を 23:17 に TERM で停止（raw.jsonl 1 627 行と log.jsonl は正常。それまでの出力：
     `work/oxy-stage2-run-1.out`）。23:18 に同じ OUT で `systemd-run --user --unit=oxy-stage2` として再起動（同じ
     `work/oxy-stage2-run.sh`、PATH は元の実行のもの `work/oxy-stage2-path.txt`、出力は `work/oxy-stage2-run-2.out` に追記）。
     処理中だった 01332 はやり直して受理。確認は `systemctl --user status oxy-stage2`、停止は `systemctl --user stop oxy-stage2`
     （または表示される bb の PID）。ユーザーがデスクトップアプリを再起動したが、unit は動き続けた。
   - **途中経過 2026-12-22 03:57**：1 499 ジョブ、受理 586（39 %）、fix レコード 329。23:13 から 170 ジョブ、受理 70（41 %、受理
     1 件あたり約 4.1 分）で、150 ジョブごとの収率は戻った（1351〜1499：41 %）。write 379/532、extend 85/158、convert 60/105、
     unit 62/105 で全種類が枠に届く見込み。containers 53 と objects 53 は話題の上限に近い。matrices は 84 ジョブで 8（10 %）、
     games は 87 ジョブで 19（22 %）。
   - **Ollama の故障で 762 ジョブを消費（2026-12-22 05:37 に発見）**：04:22:05（`oxygene-01515` の 2 回目のリクエスト）から、
     Ollama は長いリクエストすべてに約 1.4 秒で HTTP 500 `{"error":"prediction aborted, token repeat limit reached"}` を返した
     （05:37 までに journal で 764 回）。gen.bb はこの応答をジョブの結果 `model-abort` として記録して先へ進む（段階 2 の決定）
     ので、ジョブ 01515〜02276（762 件）が 1 件数秒で `model-abort` で終わり、受理は 586 から 591 にしか増えなかった。短い
     リクエスト（「Say hello」）には普通に答えた。原因は不明（journal ではスロットがキャッシュしたプロンプトの先頭を再利用して
     いた。キャッシュの破損は推測）。raw.jsonl（2 608 行）と log.jsonl は正常。Claude が 05:37 に unit を停止。
     **再開（ユーザー：「unloadして再開」）**：API で devstral を unload（`keep_alive` 0）、プロンプト 1 726 トークンのテストは
     正常終了。05:41 に同じ OUT で unit を再起動（それまでの出力：`work/oxy-stage2-run-2a.out`）。watchdog の unit
     `oxy-stage2-watchdog`（`work/oxy-stage2-watchdog.sh`、出力 `work/oxy-stage2-watchdog.out`）が、ジョブの結果が 5 件続けて
     `model-abort` なら `oxy-stage2` を止め、run と一緒に終わる。05:49 までに 4 ジョブ（compile-error、実際の応答から）、
     05:41 以降 500 なし。
     **未決（ユーザーの判断）**：(1) 762 ジョブ：未実行の 724 ジョブ（write 469、extend 111、convert 74、unit 74）では約 39 %
     で足りない（extend は残り 73 に約 190 ジョブ要る）。raw.jsonl から `model-abort` の行を除いてやり直すか、`plan-more` か。
     (2) **gen.bb の欠陥**（2026-12-24 に修正、下記）：`model-abort` が何回続いても run が止まらず、Ollama が壊れるとジョブを使い切る
     （例：N 回続いたら exit 4 で停止）。(3) Ollama の故障の原因。
   - **途中経過 2026-12-22 08:51**：受理 626、fix レコード 352。05:41 の再開から 107 ジョブ、受理 35（33 %、受理 1 件あたり
     約 5.4 分）、Ollama の 500 なし、watchdog は一度も動かず。762 件の abort を除くと収率は 626/1 621（39 %）。write 410/532、
     extend 90/158、convert 61/105、unit 65/105：未実行の 617 ジョブでは extend・convert・unit が合わせて約 67 件足りない見込み。
     containers 59（上限 60）、matrices 8、games 19。
   - **762 ジョブのやり直し（ユーザー：「方法 1」、2026-12-22 08:53）**：08:53 に unit を停止（処理中 2 ジョブ）。それまでの
     raw.jsonl：`work/oxy-stage2-raw-before-abort-removal.jsonl`（2 736 行。log.jsonl も同様に `...-log-...`、それまでの出力は
     `work/oxy-stage2-run-2b.out`）。`"verify":"model-abort"` の 762 行（ジョブ 01515〜02276。同じジョブ ID の行は他になく、fix
     レコードもなし）を `work/oxy-stage2-raw-removed.jsonl` に移し、他の 1 974 行はバイト単位でそのまま（2 つを合わせて並べ
     替えると元のファイルと一致することを確認）。log.jsonl は変えていないので、`stats` は abort のリクエストも数える。
     その後の `stats`：1 622 ジョブ、受理 626（39 %）、model-abort なし。`quota ... 900`：write 410/532（見込み 756）、extend
     90/158（168）、convert 61/105（113）、unit 65/105（120）で、再び全種類が枠に届く見込み。08:54 に unit と watchdog を再起動。
     run は 01515 から配る（08:58 までに 01515 と 01516 が受理）。残り 274 件、約 20〜25 時間（終了は 2026-12-23 05:00〜10:00
     ごろ）。
   - **途中経過 2026-12-22 20:39**：2 026 ジョブ、受理 788（39 %）、fix レコード 448。08:54 の再開から 404 ジョブ、受理 162
     （40 %、1 時間に約 14 件）、Ollama の 500 なし、watchdog は一度も動かず。やり直しは 01960 あたりまで。種類別（受理、まだ
     使える残りジョブ、見込み）：write 521/532（515、725）、extend 119/158（114、164）、convert 76/105（80、106）、unit 72/105
     （74、**98：約 7 件不足**。収率が 35 % に低下、理由は未調査）。話題の上限 60 に到達：containers、generics、objects。
     functional 58、errors 56（上限に届いた話題のジョブは配られないので、convert と unit はさらに下がりうる）。少ない話題：
     matrices 12（121 ジョブ）、games 23（107 ジョブ）、dates 30。機能：event 20 %、collections 30 %、linq 34 %。write が埋まると
     その残りジョブは飛ばされるので、残りは最大約 300 ジョブ：終了は 2026-12-23 04:00〜06:00 ごろ。その時点で残る枠（主に
     unit）は `plan-more` で devstral か Mistral Large 3 へ（ユーザーの判断）。
   - **途中経過 2026-12-22 23:17**：2 113 ジョブ、受理 824（39 %）、fix レコード 464。20:39 から 87 ジョブ、受理 36（41 %、
     1 時間に約 14 件）、Ollama の 500 なし。**write は埋まった**（533/532。2 ジョブ並行のため 1 件多い）。受理、まだ使える
     残りジョブ、見込み：extend 130/158（85、163）、convert 85/105（54、106）、unit 76/105（54、**95：約 10 件不足**）。残りは
     最大 193 ジョブ、終了は 2026-12-23 05:00 前後、合計は 900 件中 890 件前後の見込み。上限に到達した話題：containers、
     functional、generics、objects。errors 58、floating と records 各 56（convert も数件足りなくなりうる）。少ない話題：
     matrices 12（126 ジョブ）、games 24（113 ジョブ）、dates 31（129 ジョブ）。
   - **途中経過 2026-12-23 02:52**：2 213 ジョブ、受理 856（39 %）、fix レコード 474。23:17 から 100 ジョブ、受理 32（32 %、
     1 時間に約 9 件。遅くなった理由は未調査）、Ollama の 500 なし。write は完了（533/532）。受理、まだ使える残りジョブ、
     見込み：extend 144/158（29、155）、convert 95/105（20、103）、unit 84/105（22、92）で、合わせて約 18 件不足、主に unit。
     残りは最大 71 ジョブ、終了は 05:00〜05:30 ごろ。上限に到達した話題：containers、errors、functional、generics、objects、
     records。少ない話題：matrices 12（130 ジョブ）、games 25（121 ジョブ）、dates 32（137 ジョブ）。残りの枠に足すジョブは上限
     未満の話題しか使えず、その多くは devstral が苦手。未決（run の終了後にユーザーが判断）：Bedrock の Mistral Large 3（提案）
     か、devstral のジョブを追加するか。
   - **残りも devstral で続ける（ユーザー：「devstral で続ける」、2026-12-23）**：Mistral Large 3 には回さない。03:08 に、run を
     動かしたまま jobs.edn に 128 ジョブを追加（03001〜03128。追加前：`work/oxy-stage2-jobs-3000.edn`、元の 3 000 ジョブは
     そのまま）：`plan-more oxygene=80 ... 3 unit - T`、`oxygene=24 ... 4 extend - T`、`oxygene=24 ... 5 convert - T`、T は
     parsing、algorithms、games、numbers、text-report、simulation、geometry、state。外したのは dates（unit 0/15）、matrices
     （3/21）と、上限に届いたか近い話題。matrices は 12 件前後のまま終わる見込み。ジョブは多めで、埋まった種類には配られない。
     動いている bb は起動時に jobs.edn を読んだので追加分を知らない。unit `oxy-stage2-followon`
     （`work/oxy-stage2-followon.sh`、出力は `.out`）が `oxy-stage2` の終了を待ち、正常終了（出力の最終行が `exit 0 ...`）の
     ときだけ run と watchdog を起動し直す。手動や watchdog による停止、失敗の後は何も起動しないので、両方を手で起動する。
     この自動起動が実際に動くことはまだ確認していない。03:48：2 244 ジョブ、受理 870（39 %）、fix レコード 475、extend
     149/158、convert 100/105、unit 88/105。全種類が枠に届く見込み、終了は 06:30〜09:00 ごろ。
   - **途中経過 2026-12-23 05:58**：最初の 3 000 ジョブは 05:01:32 に正常終了、受理 882（extend 154/158、convert 103/105、unit
     92/105）。`oxy-stage2-followon` が 05:01:57 に run と watchdog を起動し直し、自動起動が動くことを確認。現在 2 309 ジョブ、
     受理 890（39 %）、fix レコード 478、Ollama の 500 なし。追加ジョブは 29 件を処理（すべて unit）、受理 8（28 %。見込みは
     31 %）。write 533/532、extend 154/158、convert 103/105、unit 100/105 で残り 11 件、どの種類もジョブは足りる。終了は
     07:00〜08:00 ごろ。上限に到達した話題：containers、errors、floating、functional、generics、objects、records。少ない話題：
     matrices 12、games 28、dates 35（この偏りは残る見込み）。
   - **段階 2 終了 2026-12-23 07:02**（exit 0、開始から約 73 時間）：2 339 ジョブ、受理 901（39 %。Unleashed は 33 %）、fix
     レコード 482、log.jsonl のリクエスト 8 668 回（762 件の abort の分を含む）、トークンは入力 77.7 M、出力 5.4 M。write
     533/532、extend 158/158、convert 105/105、unit 105/105。失敗：compile-error 1 122、wrong-output 234、run-error 42、copy 19、
     timeout 11、no-sections 6、no-program 4。追加した 128 ジョブのうち 59 を使い、受理 19。すべて devstral。話題別：matrices
     12、games 29、dates 35、simulation 42、text-report 43、parsing 44、他の 12 話題は 53〜60。機能別：低いのは event 20 %、
     collections 30 %、linq 34 %、最高は interpolation 53 %。
   - **50 件未満の話題の補充、matrices は除く（ユーザー：「matrices 以外を足す」、2026-12-23）**：不足 57 件（games 21、dates 15、
     simulation 8、text-report 7、parsing 6）。Unleashed と同じ方法：`work/oxy-stage2-topup.sh`、TARGET 1000 は種類の枠を開く
     ためだけ、`GEN_TOPIC_SLACK=0.899` で話題の上限を 50 に。事前に、未実行の matrices 35 ジョブ（収率 9 %）を jobs.edn から
     外した。上限だけでは配られてしまうため（外す前：`work/oxy-stage2-jobs-3128.edn`、raw.jsonl：
     `work/oxy-stage2-raw-before-topup.jsonl`）。`plan-more oxygene=68 ... 6 <types> - games` と `oxygene=34 ... 7 <types> -
     dates`（03129〜03230。種類は write 10、extend 3、convert 2、unit 2 の順繰り）。08:48 に unit `oxy-stage2` と watchdog で
     開始、出力は `work/oxy-stage2-run-2.out` に追記。受理は最大で約 958、matrices は 12 のまま。10:51：62 ジョブ、受理 19
     （31 %）、合計 920、fix レコード 497。parsing は 50 に到達、games 30、dates 40、simulation 46、text-report 46。終了は
     15:30〜18:00 ごろ。その後：7 と同じ手順でデータセットへ（fix レコードは 15 % に削減）。
   - **途中経過 2026-12-23 12:30**（補充）：補充 110 ジョブ、受理 32（29 %）。合計 2 449 ジョブ、受理 933、fix レコード 507、
     開始以降 Ollama の 500 なし。parsing と text-report は 50 に到達、simulation 49、dates 45、games 31。遅いのは games：補充
     26 ジョブで受理 2（compile-error 12、wrong-output 10、run-error 1、timeout 1）、残り約 87 ジョブで、50 に届かない可能性が
     高い（この収率なら約 38、20 % なら約 48）。見込み：終了は 16:00 ごろ、受理は合計 945〜955。
   - **補充終了 2026-12-23 17:00**（exit 0、8 時間 12 分、Ollama の 500 なし）：216 ジョブ、受理 55（25 %）。**Oxygene 全体：
     2 555 ジョブ、受理 956（37 %）**、fix レコード 523。write 582、extend 161、convert 107、unit 106。話題別：matrices 12、
     games 48（補充 113 ジョブで 19、17 %。games のジョブは残っていない）、dates・simulation・text-report・parsing は 50、他の
     12 話題は 53〜60。失敗：compile-error 1 244、wrong-output 266、run-error 48、copy 19、timeout 12、no-sections 6、
     no-program 4。unit `oxy-stage2` と `oxy-stage2-watchdog` は終了、GPU は空き。次（未着手）：7 と同じ手順でデータセットへ
     （fix レコードは 15 % に削減）。
   - **games を 50 件まで補充、2026-12-23 18:22 に終了**（ユーザーの決定。exit 0、28 分、Ollama の 500 なし）：
     `plan-more oxygene=34 ... 8 <types> - games`（03231〜03264、種類は上と同じ。追加前：`work/oxy-stage2-jobs-3230.edn`、
     `work/oxy-stage2-raw-before-games.jsonl`）、スクリプトと unit は同じ。10 ジョブを実行、受理 2、compile-error 8、残り 24 は
     不要だった。**Oxygene 最終：2 565 ジョブ、受理 958（37 %）**、fix レコード 524。write 584、extend 161、convert 107、unit
     106。matrices 12、他の 17 話題は 50〜60。unit は 2 つとも終了。次（未着手）：7 と同じ手順でデータセットへ。
   - **matrices を Mistral Large 3 で 50 件まで補充、2026-12-23 19:24 に終了**（ユーザーの決定、matrices のみ。上の「Large 3 は
     使わない」を置き換える。exit 0、21 分）：`plan-more oxygene=120 ... 9 <types> - matrices`（03265〜03384）、
     `work/oxy-stage2-large3.sh`（`GEN_MODEL=mistral.mistral-large-3-675b-instruct`、3 並列、TARGET 1100 と
     `GEN_TOPIC_SLACK=0.818` で話題の上限 50）、unit `oxy-stage2-large3`、出力 `work/oxy-stage2-large3.out`。追加前：
     `work/oxy-stage2-jobs-3264.edn`、`work/oxy-stage2-raw-before-large3.jsonl`。120 ジョブすべて実行、受理 38（32 %。devstral の
     matrices は 135 中 12、9 %）：write 27、extend 4、convert 5、unit 2。fix レコード 23。失敗：compile-error 63、wrong-output
     15、run-error 2、timeout 1、no-sections 1。呼び出し 435 回、1 回 $0.0065 として約 $2.8（概算、請求額は未確認）。
     **Oxygene 最終：2 685 ジョブ、受理 996（37 %）**、devstral 958、Large 3 38。fix レコード 547（devstral 524、Large 3 23）。
     write 611、extend 165、convert 112、unit 108。18 話題すべて 50〜60。カード用：matrices 50 件のうち 38 件が Large 3。
     次（未着手）：7 と同じ手順でデータセットへ。
   - **データセット作成、2026-12-23 20:13**（7 と同じ手順。ファイルは `work/mistral-dataset-v1-oxygene/`、git の対象外）：
     出力が変わる受理レコード 6 件を fix レコードごと除外（`exclude-flaky.tsv`：00204、00520、01836、02628、03180 はシードなしの
     乱数、02558 は今日の日付）。fix 以外 990 件と、fix 544 件のうち 175 件（15 %）で、入力 1 165 件。`clean-features` の変更は
     0 件。先に 8 並列で再検証（`shards.sh`）し、02237 が 1 回だけ run-error。単独では 4 回とも合格、ビルドでも合格したので残した
     （原因は未確認）。`qlora_dataset`、seed 1、35 分、exit 0：**1 109 件（train 1 053、valid 56）**、除外 56 件はすべて
     near-duplicate。train/valid：write 530/28、fix 165/9、extend 153/8、convert 105/6、unit 100/5。devstral 1 060、Large 3 49
     （すべて matrices、うち fix 11）。英語 985、日本語 124。話題別（fix を除く）46〜58。
     `data/mistral/dataset-v1-oxygene/` に `card.md` と共に置いた。`family.edn` は `:data-sets` と Large 3 についてのカードの注記を
     変更。`check-family` は 0 件、`tests/gen/run.sh` はすべて合格（GEN-LINT-013 はスキップ）。未実施：トークナイザ照合（tch-fpc、
     学習の前）。Unleashed の config との照合は下記。
     Hugging Face 用フォルダ `work/hf/pascal-dialects-sft-mistral-v1/`：config `oxygene`（`data/oxygene/`）と 2 方言分の README。
     **2026-12-24 に利用者が公開**（`main` = `4100ffe`）：7 ファイルを取り直してフォルダと一致。Hugging Face は config を 2 つとも
     認識。
   - **gen.bb が model-abort の連続で止まるようにした（2026-12-24、ユーザー「直して」）**：上の 2026-12-22 の欠陥を解消。
     `GEN_ABORT_MAX` 件（既定 5、全 worker を通して数える。0 は上限なし）続けて `model-abort` で終わると、メッセージを出して
     exit 4 で止まる。そのジョブは raw.jsonl に書かないので、再実行でやり直される（試行は log.jsonl に残る）。それより短い連続は
     従来どおり記録するが、行を書くのは別の結果のジョブが出たとき、または run の終了時。5 の根拠：故障の間を除き、段階 2 の
     2 つの run に abort は 1 件もない。GEN-ABORT-004〜012（修正前に失敗を確認）、`tests/gen/run.sh` はすべて合格、
     GEN-LINT-013 はスキップ。確認は偽の Ollama のみ。watchdog のスクリプトは不要になった。モデルの unload や再開は自動では
     しない。
   - **Oxygene と Unleashed の照合：重複なし（2026-12-24）**：`dataset-v1-oxygene`（1 109）と `dataset-v1`（1 111）の train と
     valid の全組み合わせを、ビルダーと同じ尺度（`DatasetFilter`、5-gram の Jaccard、基準 0.5）で比較：答えは 0 組（最高でも 0.3
     未満）、問題文も 0 組（最高 0.351、oxygene-00047 と unleashed-00413、ジェネリックなスタック）。同一のソース・問題文・ID も
     なし。出力が同じ組は 96、うち 25 文字を超えるものは 3 組で、すべて train。2 つの config は混ぜて学習できる。道具の確認：
     Oxygene 同士では fix レコードと fix 以外の組だけを検出。対象外：言い回しの違う同じ発想、`data/qwen/` のデータセット。
     プログラムと出力は `work/cross-dup/`（git の対象外）。
   - **objfpc：devstral での試行（2026-12-24、ユーザー「試行を始める」「入れて試行 2」）**：`objfpc-pilot` は 2026-12-10 の試行
     （当時 9/20）と同じ 20 ジョブを、objfpc 用ヒントなしで再実行：受理 7/20、受理 1 件あたり 9.7 回の呼び出しと約 4.8 分。
     compile-error 8、wrong-output 3、run-error 1、copy 1（few-shot の見本と同じジョブ）。続いて **objfpc 用の修正ヒント 15 個を
     `data/mistral/family.edn` に追加**：両方の試行のエラーから作り、間違った形と直した形をどれも FPC 3.2.2 で確認
     （GEN-OBJ-001〜003。GEN-OXY-006 の期待値に objfpc 15 を追加）。`objfpc-pilot2` は同じ 20 ジョブと新しい 20 ジョブ：22/40。
     同じジョブは 13/20（ヒントの元なので良く見えすぎる）、**新しいジョブは 9/20** で、事前に決めた本番に進む目安に到達。受理 1 件
     あたり全体で約 3.1 分、新しいジョブで約 4 分。ヒントを受け取った 25 ジョブのうち 12 が受理。`overloaded identifier "TBox"
     isn't a function`（compile-error 12 件中 3 件の最後のエラー）に合うヒントはまだない。試行のレコードはデータセットに入れない。
   - **objfpc の段階 2 を 2026-12-24 04:05 に開始（ユーザー「本番に進む」）**：run は `data/mistral/runs/obj-stage2`、2 580 ジョブ：
     `plan objfpc=2400 ... 5` の後に `plan-more objfpc=180 ... 6 unit,convert,extend`（Oxygene で足りなくなった種類）。write
     1 560、extend 420、convert 300、unit 300。TARGET 900、devstral、2 worker、rawpaco の検査あり（`work/obj-stage2-run.sh`）。
     systemd ユーザー unit `obj-stage2`、出力は `work/obj-stage2-run.out`。watchdog はなし（gen.bb が model-abort 5 件の連続で
     自分で止まる）。停止は `systemctl --user stop obj-stage2`、同じスクリプトで続きから再開。種類・話題・機能が few-shot の見本と
     同じジョブが 12 件（写しは copy の検査で落ちる）。07:00：114 ジョブ、受理 54（47 %）、fix レコード 23。終了見込みは
     2026-12-26 の未明から夕方。その後：50 件未満の話題の補充、データセット作り、objfpc のヒントについての `:card-notes`。
   - **途中経過 2026-12-24 19:07（objfpc の段階 2）**：583 ジョブ、受理 277（48 %）、fix レコード 114、Ollama の 500 は 0 回。
     1 時間あたり約 39 ジョブ・受理約 19 件、受理 1 件あたり 3.2 分で、開始時から一定。write 180/532（47 %）、extend 41/158
     （47 %）、convert 33/105（57 %）、unit 23/105（40 %、見込み 119 で余裕が最小）：4 種類とも埋まる見込み。不受理：
     compile-error 204、wrong-output 62、run-error 14、timeout 10、leak 8、copy 6、no-program 1、no-sections 1。話題別は
     containers 8（8/26）から records 24。matrices は 19/40 で、Oxygene のような苦手ではない。機能別は generic が最低（26 %）、
     inheritance が最高（64 %）。終了見込みは 2026-12-26、このペースなら 05:00 ごろ、終盤が遅ければ夕方まで。
   - **objfpc の段階 2：2 回の停止（2026-12-24／25）**：(1) 22:14〜01:24 はユーザーの希望で停止（GPU を使うため）。704 ジョブ、
     受理 332 の時点。(2) **2026-12-25 06:40:38 に run が exit 4 で終了**（「ollama failed: ... header parser received no
     bytes」）：06:40:28 に `unattended-upgrade` が libc6 を更新し、それを使うサービスが再起動され、Ollama も含まれていた
     （おそらく、導入済みの `needrestart` による）。journal に GPU やメモリのエラーはなく、2026-12-22 の故障とは別。その時点で
     901 ジョブ、受理 439（49 %）、fix レコード 170：write 273/532、extend 71/158、convert 56/105、unit 39/105 で、すべて埋まる
     見込み。11:19 に同じスクリプトで再開（ユーザー「再開する」）。処理中だったジョブはやり直され、失ったレコードはない。終了
     見込みは 2026-12-26 の 10:00〜20:00 ごろ。再発防止（sudo が必要でユーザーが実行、11:19 の時点では未設定）：
     `/etc/needrestart/conf.d/50_ollama.conf` に `$nrconf{override_rc}{qr(^ollama)} = 0;`。生成が終わったら消す。
   - **途中経過 2026-12-25 18:37（objfpc の段階 2）**：1 187 ジョブ、受理 580（49 %）、fix レコード 230、11:19 の再開後の Ollama
     の 500 は 0 回。再開後は 286 ジョブ・受理 141 で、1 時間あたり約 39 ジョブ・受理約 19 件とこれまでどおり。write 368/532
     （48 %）、extend 91/158（51 %）、convert 72/105（61 %）、unit 49/105（42 %、見込み 125）：すべて埋まる見込み。不受理：
     compile-error 413、wrong-output 114、run-error 33、timeout 18、leak 16、copy 9、no-program 2、no-sections 2。話題別は
     games と generics 21、parsing 22、text-report 23、containers 24 から records 50。この割合では受理 900 件の時点で 10 前後の
     話題が 50 件に届かず、補充が必要になりそう。終了見込みは 2026-12-26、このペースなら 11:00 ごろ、終盤が遅くなる分を見て
     10:00〜20:00。Ollama 用の `needrestart` の設定は 18:44 の時点で未設定。
   - **途中経過 2026-12-26 00:02（objfpc の段階 2）**：1 408 ジョブ、受理 690（49 %）、fix レコード 274、2026-12-25 11:19 以降の
     Ollama の 500 は 0 回。18:37 からは 221 ジョブ・受理 110 で、1 時間あたり約 41 ジョブ・受理約 20 件。write 440/532（48 %）、
     extend 111/158（53 %）、convert 83/105（59 %）、unit 56/105（40 %、見込み 120）：すべて埋まる見込み。不受理：
     compile-error 484、wrong-output 132、run-error 40、leak 23、timeout 24、copy 11、no-program 2、no-sections 2。話題別は
     games 22、generics 25、parsing 27 から records 56（上限 60）。受理 900 件の時点で 10 前後の話題が 50 件に届かない見込み。
     終了見込みは 2026-12-26、このペースなら 10:30 ごろ、終盤が遅くなる分を見て 10:00〜20:00。
   - **`needrestart` の設定済み（2026-12-25 21:46、ユーザーが実行）**：`/etc/needrestart/conf.d/50_ollama.conf`、内容は上記の
     とおり。確認したこと：文法は OK、本体の設定が `conf.d/*.conf` を読む、「再起動しない」になるのは `ollama.service` だけ。PC
     自体が再起動すれば run は止まる。**最後の run が終わったらユーザーが消す**：
     `sudo rm /etc/needrestart/conf.d/50_ollama.conf`。
   - **途中経過 2026-12-26 04:55（objfpc の段階 2）**：1 601 ジョブ、受理 775（48 %）、fix レコード 303、Ollama の 500 は 0 回。
     00:02 からは 193 ジョブ・受理 85（44 %）で、1 時間あたり約 40 ジョブ・受理約 17 件。write 496/532（48 %）、extend 123/158
     （51 %）、convert 93/105（58 %）、unit 63/105（39 %、見込み 112 で余裕はわずか）。不受理：compile-error 559、
     wrong-output 154、run-error 44、timeout 26、leak 24、copy 15、no-program 2、no-sections 2。話題別は games 24、generics 26、
     parsing 29、text-report 32 から records と floating 60（上限）。終了見込みは正午前後、遅ければ夕方。
   - **50 件未満の話題の補充は自動で始まる（ユーザーの指示、2026-12-26）**：unit `obj-stage2-topup`
     （`work/obj-stage2-topup.sh`、出力 `work/obj-stage2-topup.out`）が、`obj-stage2` が止まり、かつその出力の最終行が
     `exit 0 ...` になるまで待つ。停止や失敗のあとは待ち続ける。その後、同じ `gen.bb run` を TARGET 1100（種類の割当を開ける
     ためだけ）と `GEN_TOPIC_SLACK=0.818`（話題の上限 50）で実行する。そのために `jobs.edn` へ 510 ジョブを追加した
     （`plan-more`、種類は write,write,extend,convert,unit、seed 21〜30、合計 3 090 ジョブ、追加前の写しは
     `work/obj-stage2-jobs-before-topup.edn`）：games 120、generics 90、parsing 70、text-report 50、algorithms・functional・
     containers・matrices・state・dates が各 30。待機は代役の unit で、計画は写しの上で試験済み。必要なのは約 105 件、run の
     終了後 6〜7 時間の見込み。補充中に GPU を空けるには `systemctl --user stop obj-stage2-topup`、続けるにはこのスクリプトを
     同じ名前の unit として再び起動する。
   - **objfpc の段階 2 の本番は 2026-12-26 13:26 に終了**（exit 0）：1 893 ジョブ、受理 894（47 %）。write 532/532、extend
     158/158、convert 105/105、unit 99/105（unit のジョブが尽きたため）。2026-12-25 11:19 以降の Ollama の 500 は 0 回で、
     2026-12-26 06:32 の自動更新は Ollama に影響しなかった。**続けて補充が 13:26 に自動で始まった**（`obj-stage2-topup`、
     計画どおり）。
   - **途中経過 2026-12-26 18:50（補充）**：補充は 178 ジョブ、受理 64（36 %）、1 時間あたり約 33 ジョブ。不受理：
     compile-error 70、wrong-output 22、timeout 11、run-error 5、copy 3、leak 3。全体では 2 071 ジョブ、受理 958、fix レコード
     360。write 585、extend 160、convert 113、unit 100。50 件に達した話題：algorithms、containers、dates、functional、matrices、
     text-report。残り：generics 37（未実行 90 ジョブ）、games 44（97）、parsing 48（70）で、あと 21 件。終了見込みは同日の
     21:00〜23:00 ごろ。
   - **objfpc の生成は 2026-12-26 21:02 に終了**（補充、exit 0、7 時間 36 分、Ollama の 500 は 0 回）：補充は 243 ジョブ、受理 86。
     全体では 2 136 ジョブ、**受理 980**（46 %）、fix レコード 370。write 592、extend 165、convert 121、unit 102（割当に 3 件
     届かないが、そのままとした）。全話題が 50 件以上（games 51、generics 50、parsing 50）。65 時間のうち稼働は約 57 時間。
     次の生成がなければ、Ollama 用の `needrestart` のファイルは消してよい（21:35 の時点では残っている）。
   - **objfpc のデータセット作成、2026-12-26 21:34（ユーザー「データセットを作る」）**（Oxygene と同じ手順。ファイルは
     `work/mistral-dataset-v1-objfpc/`、git の対象外）：出力が変わる 3 件を fix レコードと共に除外（`exclude-flaky.tsv`：02064、
     02090、02439、いずれもゲームの `Randomize`。ソースを読んで見つけ、受理した全 1 350 件をさらに 4 回検証しても失敗したのは
     これらだけ）。fix 以外 977 件と fix 368 件中 172 件（15 %）、入力 1 149 件。`clean-features` による変更は 0 件。
     `qlora_dataset`、seed 1、2 分、exit 0：**1 110 件（train 1 054、valid 56）**、除外 39 件はすべて near-duplicate。
     train/valid：write 534/28、fix 161/9、extend 151/8、convert 114/6、unit 94/5。すべて devstral。英語 983、日本語 127。
     fix を除く話題別は 45〜61。`data/mistral/dataset-v1-objfpc/` に `card.md` と共に置いた。`family.edn` は `:data-sets` と、
     15 個のヒントについてのカードの注記を更新。`check-family`：0 件。`tests/gen/run.sh`：すべて合格、GEN-LINT-013 はスキップ。
     **ほかの config との照合**（`work/cross-dup`、基準 0.5）：Oxygene とは 0 組。**Unleashed とは答えが 4 組**：
     objfpc-00777／unleashed-01858（0.640、銀行口座）、objfpc-01717／unleashed-00598（0.563）、objfpc-01460／unleashed-00839
     （0.554）、objfpc-02240／unleashed-00839（0.503、以上 3 組はスタック）。問題文は 0 組。データには残すが、unleashed-00839 は
     Unleashed の valid にある：**2 つの config を混ぜるときは objfpc-01460 と objfpc-02240 を train から外す**（将来の config
     `all` でも同じ）。`data/qwen/` のデータとは比べていない。
     Hugging Face 用フォルダ `work/hf/pascal-dialects-sft-mistral-v1/`：config `objfpc`（`data/objfpc/`）と 3 方言分の README。
     **2026-12-26 に利用者が公開**（`main` = `14ec990`）：ダウンロードし直した 10 ファイルはすべてフォルダと一致し、
     Hugging Face は 3 つの config を正しい件数で認識。未実施：トークナイザ照合（tch-fpc、学習の前）。
   - **fpc-delphi を 2026-12-27 に開始（利用者：「fpc-delphiの試行を始める」）**。devstral、2 ワーカー、rawpaco の検査あり、plan の seed 1227。
     試行 1 `data/mistral/runs/fpcdelphi-pilot`（20 ジョブ、ヒントなし）：10/20 受理、受理 1 件あたり 6.0 回の呼び出し（objfpc の試行 1 は 7/20）。
     試行 2 `fpcdelphi-pilot2`（40 ジョブ、ヒント 25 個、利用者：「入れて試行 2」）：17/40。試行 1 と同じ 20 件は 11、新しい 20 件は 6 だけ
     （目安は 9）。ヒントは試行 1 のエラーから作ったため、新しいジョブのコンパイルエラー 44 回のうち一致は 17 回。ヒントの次の回も
     30 回中 21 回がコンパイルエラー（ヒントなしは 25 回中 17 回）で、ヒントの効果はまだ示されていない。
     ヒントを 50 個に拡大（利用者：「入れて試行 3」）。材料は試行 2 と `obj-stage2` のエラー。新しいものはどれも FPC 3.2.2 で確認
     （間違った形でそのメッセージが出て、正しい形は動く）。試行 2 のコンパイルエラー 67 回中 55 回（材料の一部）、`obj-stage2` の
     4 394 回中 2 236 回に一致（25 個では 1 888 回）。テストは GEN-FPD-001〜004 と GEN-OXY-006。
     試行 3 `fpcdelphi-pilot3`：新しい 40 ジョブ（00041〜00080）、07:10 開始、出力は `work/fpcdelphi-pilot3.out`。
     **本番は自動で始まる**（利用者が就寝前に指示）：unit `fpcdelphi-stage2`（`work/fpcdelphi-stage2-run.sh`、出力は
     `work/fpcdelphi-stage2-run.out`）が試行 3 を待ち、正常に終わって 18 件以上受理のときだけ進む。それ以外は何も始めず、利用者が決める。
     run は `data/mistral/runs/fpcdelphi-stage2`、2 580 ジョブ（`plan fpc-delphi=2400 ... 5`、`plan-more fpc-delphi=180 ... 6
     unit,convert,extend`）、TARGET 900。補充は用意していない。止まった run は同じスクリプトで続けられる。
     `/etc/needrestart/conf.d/50_ollama.conf` は今はない：本番が動いていたら、2026-12-28 06:23 の自動更新より前に利用者が入れ直す。
     **試行 3 は 08:02 に終了（exit 0）：31/40 受理**、fix 15 件、受理 1 件あたり 3.5 回の呼び出し。コンパイルエラー 52 回中 34 回に
     ヒントが一致し、その次の回は 34 回中 14 回がまたコンパイルエラー。修正なしの 1 回目での受理も増えた（40 件中 4 → 8）ので、
     伸びの一部はヒントではなくジョブの違いによる。
     **本番は 2026-12-27 08:02:19 に自動で開始。** 16:28 時点：326 ジョブ、**受理 171**（52 %、最初の 100 件ごとに 52、51、50）、
     fix 82 件、Ollama の 500 は 0 回。write 117/532、extend 22/158、convert 20/105、unit 12/105（収率 38 %）。
     コンパイルエラー 580 回中 332 回にヒントが一致。1 時間に約 20 件の受理で、終わりは 2026-12-29 の早朝から昼ごろの見込み。
     今の収率では matrices、text-report、games は用意したジョブで 50 件に届かない計算（まだ各 20 ジョブ未満）。
     話題ごとの状態は `work/fpcdelphi-topup-need.bb` で見られる。`50_ollama.conf` は 16:29 時点でまだない。
     16:58 に利用者の希望で停止（ゲームで GPU を使うため。347 ジョブ中 183 件受理、モデルも解放）、21:43 に同じスクリプト・同じ unit 名で
     再開。21:51 時点で 352 ジョブ中 187 件受理（53 %）、Ollama の 500 は 0 回。終わりは 2026-12-29 の朝から夕方ごろの見込みに変更。
     `/etc/needrestart/conf.d/50_ollama.conf` は 21:51 に利用者が入れ直した（文法と `ollama.service` への一致を確認済み）。
     生成がすべて終わったら消す。
     **2026-12-28 03:34 の経過**：569 ジョブ中 304 件受理（53 %）、Ollama の 500 は 0 回。write 213/532、extend 37/158、convert 33/105、
     unit 21/105。1 時間に約 21 件で、本番の終わりは 2026-12-29 の朝から夕方ごろの見込み。弱い話題は matrices 9/38、games 10/33、
     text-report 11/34。
   - **fpc-delphi の 50 件未満の話題の補充は自動で始まる（利用者、2026-12-28：「補充も予約する」）**：unit `fpcdelphi-stage2-topup`
     （`work/fpcdelphi-stage2-topup.sh`、出力は `work/fpcdelphi-stage2-topup.out`）。`obj-stage2-topup` と同じ作りで、本番の `exit 0` を
     待ってから TARGET 1100、話題の上限 50 で動く。`jobs.edn` に 520 ジョブを追加（`plan-more`、seed 21〜28、種類は
     write,write,extend,convert,unit,write,extend。合計 3 100、追加前の写しは `work/fpcdelphi-stage2-jobs-before-topup.edn`）：
     matrices 150、games 120、text-report 80、parsing と dates 各 40、records・state・generics 各 30。種類・話題・機能の組み合わせは
     520 件で 284 通り。待ち方は代わりの unit で（実行中、停止、失敗、終了）、計画は写しの上で試した。必要なのは約 80 件、約 7 時間の
     見込み。そのとき GPU を空けるには `systemctl --user stop fpcdelphi-stage2-topup`、続けるには同じ名前の unit でスクリプトを再び始める。
   - **2026-12-28 13:25 の経過（fpc-delphi の本番）**：974 ジョブ中 547 件受理（56 %、直近の 100 件ごとに 58、61、60、65）、fix 247 件、
     Ollama の 500 は 0 回。06:23 の自動更新で Ollama は再起動されなかった。write 377/532、extend 70/158、convert 55/105、
     unit 45/105（収率 47 %）。1 時間に約 25 件で、本番の終わりは 2026-12-29 の 4〜8 時ごろ、補充は昼から夕方ごろの見込み。
     弱い話題は text-report 13/53（あと約 151 ジョブ必要、未実行 171）、games 16/49、matrices 18/58。
   - **不受理のジョブを 2026-12-28 に分析（読むだけ、利用者の依頼）**。raw.jsonl には不受理のジョブの最後の答え、log.jsonl には各回の
     メッセージと出力が残る。スクリプトは `work/reject-analysis*.bb`。不受理／ジョブ：Unleashed 1 943/2 912、Oxygene 1 689/2 685、
     objfpc 1 156/2 136（詳しくは未分析）、fpc-delphi 468/1 068（実行中）。
     - **行末の空白だけの違い**（プログラムは最後の項目のあとにも空白を書くが、予想の出力にはない）：Unleashed 36、Oxygene 28、
       objfpc 51、fpc-delphi 32、計 147 ジョブが wrong-output で終わっていた。
     - fpc-delphi：`for var` などその場での変数宣言、実行文での record の値 `(Name: ...; ...)`、`Create` のない record の `Create`、
       比較関数（`TComparer`、`IComparer`）。dates の 12 ジョブは出力なしで、見た 3 件は自作の `DaysBetween` が自分自身を呼んでいた。
     - Unleashed：実行文での record の値（`Name` が見つからない 34 件）、`async` と `lock` の間違った形。`ReadLn(...)` を使った答えは
       139 件中 3 件だけ受理。
     - Oxygene：`new array of array of T[n]` が 3 次元と読まれる（約 70 件、多くは matrices と games）、引数をカンマで区切る（79）、
       `implementation` の置き場所の間違い（74）、`result` を名前に使う（26）、C# の書き方（`null`、`this`、`{x:F2}`）。
     - Unleashed と Oxygene：`and`／`or` でつないだ比較のかっこ忘れ。
     **利用者の決定**：(1) 行末の空白は、生成が（補充も含めて）終わってから検討する。fpc-delphi のデータセットはそのあとに作る。
     (2) **`ReadLn(N)` を教えるデータを作る**（「ReadLn(N)を上手にかけるようになるデータを生成したいです」）。前にここに書いた決定
     （値はコードに書く）は、同じ日に利用者が取り消した。設計は利用者が承認（「この案で進める」）：`docs/drafts/readln-input_jp.md`。
     新しい話題 `input`、レコードの項目 `stdin`、検証が `main.stdin` を流し込む。方言ごとに受理 50 件、入力の検査つきは 20 %。
     まだ何も実装していない：**補充が終わるまで `data-spec/`、`gen/`、`work/bin/qlora_verify` を変えない**（補充は始まりから使う）。
     今の `data-spec/spec.md` は標準入力を禁止している。それでも `ReadLn(...)` を使った答え：Unleashed 139（timeout 70、
     compile-error 62、受理 3）、objfpc 65（受理 2）、Oxygene 9（0）、fpc-delphi 6（1）。
     **2026-12-28 20:24 の経過**：900 件中 725 件受理、1 272 ジョブ（57 %）、1 時間に約 25 件、2026-12-27 21:43 の再開から
     Ollama の 500 は 0 回。write 498/532、extend 98/158、convert 70/105、unit 59/105。50 件以上の話題：floating 54、objects 54、
     numbers 53。弱い話題：text-report 20/67 ジョブ、games 22/68、matrices 22/68。この収率なら未実行のジョブ（157、179、230）で
     それぞれ 50 件に届く。終わりの見込み：本番は 2026-12-29 の 3〜6 時ごろ、補充は昼から夕方。
     **2026-12-29 05:23 の経過**：900 件中 895 件受理、1 594 ジョブ（56 %）、Ollama の 500 は 0 回。write、extend、convert は割当に
     届き、unit は 100/105（45 %）。20:24 からは 1 時間に約 19 件。本番は 6 時前後に終わり、補充が自動で始まる。50 件未満は 7 話題、
     不足は計 83 件：games 25、text-report 28、matrices 33、dates 43、generics 43、parsing 46、algorithms 49。約 240 ジョブ、
     7〜9 時間で、終わりは 2026-12-29 の昼過ぎから夕方の見込み。
     **本番と補充は 2026-12-29 に終了**：本番 05:35（exit 0、受理 900）、補充 05:35〜12:37（exit 0）。1 795 ジョブ、**受理 982
     （55 %）**、fix レコード 414：write 597、extend 165、convert 114、unit 106。18 話題すべて 50 件以上。Ollama の 500 は全体で
     1 回。06:32 の自動更新で Ollama は再起動しなかった。
     **空白だけの違いで落ちたもの**（行末の空白と最後の空行を除くと出力と `expected_stdout` が同じ）：実際の出力を正解にすると
     166 件中 146 件が通る（fpc-delphi 43/51、objfpc 43/51、Unleashed 32/36、Oxygene 28/28、うち matrices 13）。利用者：
     「やり直させる」。`gen.bb`：`wrong-output` の修正依頼の文が、空白（または復帰文字）だけの違いだと伝え、その行を引用する（文は
     Claude が書いた）。新しい命令 `redo-blanks OUT NEW` は、該当ジョブの最後の答えの続きを新しい実行フォルダで行う。OUT は読むだけ
     （GEN-BLANK-001〜009）。`data/mistral/runs/fpcdelphi-blanks` 13:55〜14:58：**51 件中 38 件受理（75 %）**。残りは空白のまま 7、
     別の違い 4、leak 2。text-report は 9 件中 2 件だけ。受理は合計 1 020。objfpc（51）、Unleashed（36）、Oxygene（28）は未実施で、
     利用者が決める。公開済みなので、入れるには新しい版が必要。
     **データセットを作成（利用者：「fpc-delphi のデータセット」）**、ファイルは `work/mistral-dataset-v1-fpcdelphi/`（git の対象外）：
     出力が変わる 2 件を除外（01070、02033、`Randomize`。受理 1 434 件すべてを 4 回検証し直した）。fix 以外 1 018 と fix 413 中 180、
     入力 1 198。`clean-features` の変更 0。`qlora_dataset`、seed 1：**1 171 件（train 1 114、valid 57）**、不受理 27
     （near-duplicate 23、dialect 2、verify 2：00116 と 00383 は NUL 文字を出力する）。write 568/30、fix 170/7、extend 167/9、
     convert 110/6、unit 99/5。英語 1 021、日本語 150。fix を除く話題別は 50〜63。`check-family` 0 件。気づいたが残したもの：
     fpcdelphi-02263 はサイコロの平均と言いながら常に 0 を出す（検査では見つからない）。
     **先に分割を修正（利用者：「直してから公開」）**：fix レコードは元のレコードと同じ答えを持つのに、train と valid に別々に
     振り分けていた。今回は valid 59 件中 16 件の答えが train にもあった（Unleashed 56 件中 13、Oxygene 15、objfpc 21、Qwen v1 は
     272 件中 71、v1.2 は 255 件中 71）。`src/DatasetCli.pas`（`BaseOf`）：fix レコードは元のレコード（同じソース、なければ
     Jaccard 0.5 以上で最も近いもの）と同じ側に入る。今は 0 件。UT-DatasetCli-118 と 119、UT 209/209、行 100 %、ITa T19 と T30 は OK。
     公開済みのセットの重なりは次の版まで残る。Mistral 版の README には書いたが、Qwen 版の README にはまだない。tch-fpc の
     DESIGN 8.16 にもこの規則はまだない。
     **ほかの config との比較**（上限 0.5）：Oxygene は 0 組、Unleashed は 7 組（すべて train）、objfpc は 15 組。objfpc と混ぜるときは
     fpcdelphi-00603、fpcdelphi-00603-fix、objfpc-01206 を train から外す。Hugging Face 用のフォルダと README は準備済み
     （config `fpc-delphi`）。**2026-12-29 に利用者が公開**（`main` = `bd8f5d2`）。15 ファイルを取り直し、フォルダと一致。次は `ReadLn` のデータ（下記）。
     未実施：トークナイザ照合（tch-fpc、学習の前）。
   - **T31、`ReadLn(N)` のデータ（2026-12-29/30、利用者：「ReadLn を始める」）**：設計は `docs/external-design/T31-external.md`。
     検証プログラムは、ソースの隣の `<名前>.stdin` の中身をプログラムに渡す（ファイルがなければ今までどおり）。レコードは `stdin` の欄を
     持てる。`gen/input.bb` と **spec-v6** で話題 `input` を追加：devstral は `### stdin` も書き、ジョブごとに読み方と題材を指定する。
     新しい結果 `no-input`。UT 220/220、行 100 %、ITa T31 は 6/6 OK。
     **試行（fpc-delphi）**：1 回目（2026-12-29 17:03、10001〜10020）は 16/20。ただし 20 件中 12 件が偶数の数え上げか二乗の和で、
     `IOResult` は 0 件、10006 は余分な 0 を読んでいた（`while not Eof do Read(N)`）。題材の指定、これらの検査、誤入力の 2 種類を追加
     （「直して再試行」）。2 回目（17:26、10021〜10040）は 10/20 で、題材はばらけたが `IOResult` は 2 件中 0。注意を 2 つ追加：
     `ReadLn(N)` は行の残りを捨てる。`IOResult` は 1 回呼ぶと 0 に戻る。
     **本番（「足して本番へ」）**：2026-12-30 01:10 から、ユーザー unit `input-main`（`work/input-main-run.sh`、出力は
     `work/input-main.out`。もう一度起動すると続きから進む）。`data/mistral/runs/{fpcdelphi,objfpc,unleashed,oxygene}-input` をこの順に：
     fpc-delphi はあと 26 件（試行の 26 件中 24 件を使う）。ほかは先に 20 件流し、10 件以上受理のときだけ 50 件まで。
     01:49 時点で fpc-delphi は 33 ジョブ中 22 件受理。終わりは朝から昼ごろの見込み。
     **そのあと**：受理されたプログラムを全部読み、間違ったものを外す（`expected_stdout` を間違った出力に合わせたものは検査を通る）。
     分かっているもの：fpcdelphi-10006 と 10022（50、25、75 の合計を 0 セントと出す）は外す。次にデータセットの新しい版。
     生成がすべて終わったら、利用者が `/etc/needrestart/conf.d/50_ollama.conf` を消す。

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
S4（T29）：`gen/gen.bb` に系統の層（`gen/family.bb`、門、`check-family`、`family`）。few-shot のファイルと修復ヒントを
移し、テスト 21 件が通る。生成はしていない。
S5 と T28：tch-fpc は移したファイルを消し、`qlora_tokenize --check` を得た。ここでは構築器からトークナイザの
照合を外し、3 つのユニットが離れた。生成はしておらず、レコードには触れていない。
一時ディレクトリの後始末（2026-12-14、利用者の判断）：`qlora_dataset` と `qlora_eval` は、レコード／返答ごとの作業
ディレクトリをその直後に、作業ルート `<temp>/qlora-*-<pid>` を終了時に消す。exit 1 でも消す（v1.2 の 1 回で `/tmp` に
3.6 GB 残っていた）。`RemoveTree` はディレクトリへのシンボリックリンクをたどらない（リンク先を空にしていた）。
UT ゲート 193/193、行 100 %。ITa の T19、T20、T22 は OK で、`/tmp/qlora-*` は残らない。
