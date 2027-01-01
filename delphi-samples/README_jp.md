# Delphi コンパイル確認用のサンプル

English version: [README.md](README.md)

devstral が書いた Delphi プログラムを、本物の Delphi で確かめるために集めたもの。
Free Pascal で近似的に検査しただけなので、合格したものも Delphi で通るとは限らない。
集計は [TALLY_jp.md](TALLY_jp.md) (2026-12-31 16:25 時点の 633 件について)。

- `accepted/`: 検査に合格した 1,047 件 (うち本番 `s2` は 902 件で全部)
- `hold/`: コンパイルに失敗した 265 件 (2026-12-31 16:25 時点)。分類ごとに分けて保留している
  - `A-grammar` 文法エラー、`B-no-such-api` 存在しない API、`C-mixed-dialect` 方言の混在、
    `D-fpc-unsupported` FPC が未対応、`Q-unsure` 要確認
- `index.tsv`: 全件の一覧 (タブ区切り)

1 フォルダーが 1 プログラム。

| ファイル | 内容 |
|---|---|
| `main.dpr` | プログラム本体。検査のときの名前は `main.pas` で、中身と行番号は同じ |
| `<ユニット名>.pas` | 本体が使うユニット (あるときだけ) |
| `expected.txt` / `stdin.txt` | 期待する出力 / 標準入力 (あるときだけ) |
| `error.log` | FPC のエラー全文 (`hold/` だけ) |
| `meta.json` | ID、生成の回、分類、結果、コンパイラ、オプション |

## ID

`s2-00141` は生成の回と仕事の番号。末尾の `-a0` は、あとで合格した仕事の、失敗した試行 (0 が最初)。

| 記号 | 生成の回 |
|---|---|
| `p1`〜`p4` | `delphi-pilot`〜`delphi-pilot4` |
| `s2` | `delphi-stage2` (本番。合格は全部、失敗は 2026-12-31 16:25 まで) |
| `cs` | `devstral-self` (比較用) |
| `cf`、`cx` | `devstral-fixed`、`devstral-fixed-ex` (比較用) |

**`cf` と `cx` は学習データに使ってはいけない。** 問題文を Claude が書いたため。
`meta.json` に `"never_training": true` がある。

## 注意

- ソースとテキストは、どの環境で取り出しても改行が CRLF になる (`.gitattributes`)。
- 16 個のソースは ASCII 以外の文字を含む。UTF-8 で BOM は無いので、Delphi に文字コードを指定する必要がある。
- 失敗した途中の試行の多くは、コードが元の記録に無いため入っていない。
