# Delphi コンパイル失敗の集計

記録は生成の途中 (2026-12-31 16:25 JST) で切り取ったもの。
本番の生成 `delphi-stage2` はその後も続いているので、最終的な件数は変わる。

## 使ったコンパイラ

- Free Pascal **3.3.1、Unleashed 版** (x86_64-linux、2026-11-06 ビルド)。`/usr/bin/fpc` の 3.2.2 ではない。
- オプション: `-Mdelphiunicode -Manonymousfunctions -Mfunctionreferences -Minlinevars -gh -vew -l-`
- ふつうの `-Mdelphi` との違い: `string` が UnicodeString になり、無名関数、`reference to`、inline var が有効になる。
- コンパイルの前に、ソースの写しでユニット名を置き換えている
  (`System.SysUtils` → `SysUtils`、`System.Generics.Collections` → `Generics.Collections` など)。
- 保存した 265 件を同じ手順でコンパイルし直し、最初のエラーが元の記録と全件一致することを確かめた。

## 件数

コンパイル失敗は 2 通りに数えた。

- 直しを含む**全試行**では 912 回。元の記録はエラーの 1 行だけを残し、コードは残していない。
- コードが残っていて分類できたのは **265 件**。
  - 最終失敗 122 件: 直しても最後までコンパイルできなかったもの。
  - 初回失敗 143 件: 一度失敗し、あとで合格したもの。失敗した最初のコードが修正用の記録に残っていた。
- 残り 647 回分のコードは保存できない。265 件はその標本ではないので、割合を 912 回に当てはめないこと。

| 分類 | 計 | 割合 | 最終失敗 | 割合 | 初回失敗 | 割合 |
|---|---:|---:|---:|---:|---:|---:|
| A 文法エラー | 180 | 67.9 % | 92 | 75.4 % | 88 | 61.5 % |
| B 存在しない API・ユニット・メソッド | 50 | 18.9 % | 16 | 13.1 % | 34 | 23.8 % |
| C 方言やバージョンの混在 | 15 | 5.7 % | 5 | 4.1 % | 10 | 7.0 % |
| D 正しい Delphi だが FPC が未対応 | 8 | 3.0 % | 4 | 3.3 % | 4 | 2.8 % |
| 要確認 | 12 | 4.5 % | 5 | 4.1 % | 7 | 4.9 % |
| 計 | 265 | 100 % | 122 | 100 % | 143 | 100 % |

A と B の内訳:

| 内訳 | 計 | 内容 |
|---|---:|---|
| A-rule | 121 | 型の不一致、`and` / `or` の括弧忘れ、二重宣言、本体の書き忘れなど |
| A-syntax | 38 | 予約語を名前に使うなど、文の形そのものの誤り |
| A-uses | 21 | 名前は実在するが、それを含むユニットが `uses` に無い |
| B-lib | 34 | 標準ライブラリに無い名前や、無い呼び出し方 |
| B-own | 16 | 自作の型に宣言していないメソッドの呼び出し (多くはレコードの `Create`) |

## 分け方

- コンパイラが最初に出したエラーの原因で分けた。
- 最初の原因が FPC の制限でも、残りのコードに Delphi でもエラーになる箇所があれば、その箇所で分けた。
  FPC の制限で最初に止まったのは 31 件。うち D が 8 件、要確認が 6 件、ほかの誤りもあったものが 17 件。
- D は、制限の部分だけを書き換えて残りが最後までコンパイルできることを確かめた 8 件。
- 指定の 4 分類に当てはまらない型や宣言の誤りは、文法エラーに含めた。
- C は、別の Pascal 方言や別の言語の書き方と、FPC だけにある名前。
- 判定はコードを読んで行った。**本物の Delphi では 1 件も確かめていない。**

inline var、`reference to`、`System.*` のユニット名は検査で対応済みなので、D は少ない。
残った 8 件の理由は、`TFunc` / `TProc` が無い (3 件)、入れ子のジェネリクス (2 件)、型を書いた `for var` (2 件)、`ToString` の override (1 件)。
FMX や VCL を使うプログラムも、失敗の中には無かった。

FPC が文句を言わず Delphi では通らない点もある。クラスの外に書いたジェネリックな関数がそれで、
失敗のうち 8 件に含まれる (`meta.json` の `global_generic_routine`)。

## 代表例

### A 文法エラー

**[s2-00141-a0](hold/A-grammar/s2-00141-a0/)** `and` は `=` より先に計算されるので、比較に括弧が要る。

```pascal
begin
  if FState = 'START' and Command = 'begin' then
  begin
    FState := 'PROCESSING';
    PrintState;
    Exit;
```
```text
main.pas(28,23) Error: Operator is not overloaded: "Constant String" and "UnicodeString(1200)"
```

**[s2-00354-a0](hold/A-grammar/s2-00354-a0/)** `File` は予約語なので変数名に使えない。

```pascal
var
  Numbers: TList<TNumber>;
  File: TextFile;
  N: TNumber;
```
```text
main.pas(14,3) Fatal: Syntax error, "BEGIN" expected but "FILE" found
```

**[s2-00212-a0](hold/A-grammar/s2-00212-a0/)** `TComparer` は実在するが、`uses` に `System.Generics.Defaults` が無い。

```pascal

    Points.Sort(TComparer<Point>.Construct(
      function(const A, B: Point): Integer
      begin
        Result := A.Distance - B.Distance;
      end
    ));
```
```text
main.pas(39,17) Error: Identifier not found "TComparer"
```

### B 存在しない API・ユニット・メソッド

**[s2-00272-a0](hold/B-no-such-api/s2-00272-a0/)** `System.Linq` は .NET のもので、Delphi に無い。

```pascal
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Linq;

```
```text
main.pas(6,13) Fatal: Can't find unit System.Linq used by CalculatorDemo
```

**[s2-00396-a0](hold/B-no-such-api/s2-00396-a0/)** `TSet<T>` という型は標準ライブラリに無い。

```pascal

  SetOperations = class
  public
    class function Intersect<T>(A, B: TSet<T>): TSet<T>;
  end;

```
```text
main.pas(12,43) Error: Identifier not found "TSet"
```

**[s2-00355](hold/B-no-such-api/s2-00355/)** `Randomize` は引数を取らない。乱数の種は `RandSeed` に入れる。

```pascal
begin
  Randomize(42); // Fixed seed for consistent output
  SetLength(shapes, 2);
```
```text
main.pas(55,3) Error: Wrong number of parameters specified for call to "Randomize"
```

### C 方言やバージョンの混在

**[p2-00041](hold/C-mixed-dialect/p2-00041/)** `TStringArray` は FPC だけにある型。Delphi では `TArray<string>` を使う。

```pascal
  Employees: TList<TEmployee>;
  InputLine: string;
  Parts: TStringArray;
  E: TEmployee;
begin
  Employees := TList<TEmployee>.Create;
  try
    while not Eof do
    begin
      ReadLn(InputLine);
      Parts := InputLine.Split([' ']);
      try
```
```text
main.pas(28,25) Error: Incompatible types: got "TUnicodeStringArray" expected "TStringArray"
```

**[s2-00468-a0](hold/C-mixed-dialect/s2-00468-a0/)** `class method` は Oxygene の書き方。

```pascal
type
  TSetOperations = class
  public
    class method Intersect(Set1, Set2: TList<Integer>): TList<Integer>;
  end;

```
```text
main.pas(11,11) Error: Procedure or Function expected
```

**[s2-00380](hold/C-mixed-dialect/s2-00380/)** `for each` は Oxygene の書き方。

```pascal
implementation

function Calculator.Sum(Values: TList<Integer>): Integer;
begin
  Result := 0;
  for each Value in Values do
    Result := Result + Value;
end;

```
```text
MathUtils.pas(19,7) Error: Identifier not found "each"
```

### D 正しい Delphi だが FPC が未対応

**[s2-00452-a0](hold/D-fpc-unsupported/s2-00452-a0/)** `TProc` は Delphi の `System.SysUtils` にあるが、この FPC には無い。

```pascal
uses
  System.SysUtils;

type
  Counter = class
  public
    procedure Count(Callback: TProc);
  end;

```
```text
main.pas(11,36) Error: Identifier not found "TProc"
```

**[cs-00107](hold/D-fpc-unsupported/cs-00107/)** 入れ子のジェネリクス `TList<TBox<Integer>>.Create` を、この FPC は式の中で読めない。

```pascal
var
  Boxes: TList<TBox<Integer>>;
  StrBoxes: TList<TBox<String>>;
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
begin
  Boxes := TList<TBox<Integer>>.Create;
  try
    IntBox.SetValue(42);
    Boxes.Add(IntBox);
    IntBox.SetValue(100);
```
```text
main.pas(33,22) Error: Identifier not found "TList"
```

**[cf-00115](hold/D-fpc-unsupported/cf-00115/)** `for var` に型を書く形を、この FPC は読めない。

```pascal
    WriteLn('Items: ', Bag.Count);
    countDifferent := 0;
    for var c: TColor in different do
      Inc(countDifferent);
    WriteLn('Different: ', countDifferent);
```
```text
main.pas(65,36) Error: Error in type definition
```

### 要確認

**[s2-00505](hold/Q-unsure/s2-00505/)** FPC の制限で止まる。そのうえ `TList<Integer>.Create(Cols)` を Delphi が受け付けるか分からない。

```pascal
constructor TMatrix.Create(Rows, Cols: Integer);
var
  I: Integer;
  RowList: TList<Integer>;
begin
  FData := TList<TList<Integer>>.Create;
  for I := 0 to Rows - 1 do
  begin
    RowList := TList<Integer>.Create;
    RowList.AddRange(TList<Integer>.Create(Cols));
    FData.Add(RowList);
```
```text
main.pas(27,23) Error: Identifier not found "TList"
```

**[s2-00263](hold/Q-unsure/s2-00263/)** 外側にある変数と同じ名前の inline var を、Delphi が許すか分からない。

```pascal
procedure TVendingMachine<T>.DisplayInventory;
var
  SortedItems: TList<T>;
  CurrentItem: T;
  Quantity: Integer;
begin
  SortedItems := TList<T>.Create;
  try
    for var Pair in Items do
      SortedItems.Add(Pair.Key);
    SortedItems.Sort;
    for var CurrentItem in SortedItems do
    begin
      Quantity := Items[CurrentItem];
      WriteLn(Quantity, ' x ', CurrentItem);
    end;
```
```text
main.pas(48,13) Error: Duplicate identifier "CurrentItem"
```

**[s2-00430-a0](hold/Q-unsure/s2-00430-a0/)** `IntToBin` は FPC の `StrUtils` にある。新しい Delphi にもあるか分からない。

```pascal
  while not Eof do
  begin
    ReadLn(Number);
    BinaryString := IntToBin(Number, 32);
    WriteLn(BinaryString);
  end;
end.
```
```text
main.pas(14,21) Error: Identifier not found "IntToBin"
```

## コンパイル失敗以外の結果

分類の対象外。生成した 672 件それぞれの最終結果:

| 結果 | 件数 | 意味 |
|---|---:|---|
| accepted | 368 | 合格 |
| compile-error | 122 | コンパイル失敗 (上の表の最終失敗) |
| wrong-output | 81 | 出力が期待と違う |
| run-error | 36 | 実行時エラー |
| not-delphi | 14 | FPC は通すが Delphi に無い書き方が見つかった |
| copy | 13 | 手本の写しに近い |
| not-as-asked | 11 | 頼んだ内容と違う |
| leak | 10 | メモリの解放漏れ |
| no-program | 8 | プログラムが無い |
| timeout | 4 | 時間切れ |
| reviewed | 3 | 見直しの段階で不合格 |
| no-sections | 2 | 返答の形式が違う |
