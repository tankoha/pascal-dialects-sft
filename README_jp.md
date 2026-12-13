# pascal-dialects-sft

（[README.md](README.md) の日本語訳です。内容が食い違う場合は英語版が正です。）

Pascal の方言 (Unleashed Pascal、FPC の objfpc と delphi モード、Delphi、Oxygene) の SFT
データセットの道具とデータ。tch-fpc の `samples/qwen-lora` から分けた (tch-fpc の `docs/DESIGN.md`
8.21)。移したファイルの履歴は tch-fpc に残る。学習は tch-fpc に残る。

**生成器の系統。** `data/<系統>/` のデータセットは、その `family.edn` が許すモデルの出力だけで
できている。名前は 1 つのモデルではなく系統を表す。`data/qwen/`（公開したままの v1、v1.1、v1.2）は過去のもので混在
（Qwen と Mistral Large 3）。`data/mistral/` が新しい系統。
`gen/gen.bb` がこれを守らせる：どのコマンドも `GEN_FAMILY=<系統>` か `data/<系統>/runs/` の下の OUT が要り、
`check-family DIR` は系統が許さないモデルのレコードや few-shot の例を挙げる（テスト：`bash tests/gen/run.sh`）。

| パス | 何 |
|---|---|
| `gen/gen.bb` | 生成のドライバ (Babashka) |
| `data-spec/` | 生成器に渡すデータの仕様 |
| `src/` | 検証器 (`DialectVerify`、`qlora_verify`)、データセットの組み立て (`DatasetFilter`、`DatasetCli`、`qlora_dataset`)、評価 (`EvalCli`、`EvalReport`、`qlora_eval`) |
| `eval/` | 学習に使わない評価のタスク |
| `tests/` | UT (`tests/ut`) と ITa (`tests/ita`) |
| `docs/` | 外部設計と詳細設計、流れ図 |
| `HANDOFF.md`、`progress.md` | 作業の進み具合 |

ビルド：`./build.sh` (Free Pascal 3.2.2 だけでよい) がプログラムを `work/bin/` に置く。
カバレッジ付きの UT：`bash .sdlc/ut-coverage.sh` (kcov と Babashka が要る)。

ライセンス：MIT OR Apache-2.0 (`LICENSE-MIT`、`LICENSE-APACHE`)。
