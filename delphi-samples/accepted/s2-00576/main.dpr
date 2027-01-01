program MatrixAddition;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix = array of array of Integer;

  TUtils = class
  public
    class function AddMatrices<T>(A, B: TMatrix): TMatrix;
  end;

class function TUtils.AddMatrices<T>(A, B: TMatrix): TMatrix;
var
  i, j: Integer;
  MatrixSum: TMatrix;
begin
  SetLength(MatrixSum, Length(A));
  for i := 0 to High(A) do
  begin
    SetLength(MatrixSum[i], Length(A[i]));
    for j := 0 to High(A[i]) do
      MatrixSum[i][j] := A[i][j] + B[i][j];
  end;
  Result := MatrixSum;
end;

var
  MatrixA, MatrixB, Sum: TMatrix;
  i, j: Integer;
begin
  // 3x3行列の初期化
  SetLength(MatrixA, 3);
  SetLength(MatrixB, 3);
  for i := 0 to 2 do
  begin
    SetLength(MatrixA[i], 3);
    SetLength(MatrixB[i], 3);
    MatrixA[i][0] := i + 1;
    MatrixA[i][1] := i + 2;
    MatrixA[i][2] := i + 3;
    MatrixB[i][0] := 2 * (i + 1);
    MatrixB[i][1] := 2 * (i + 2);
    MatrixB[i][2] := 2 * (i + 3);
  end;

  Sum := TUtils.AddMatrices<Integer>(MatrixA, MatrixB);

  // 結果の出力
  for i := 0 to 2 do
  begin
    for j := 0 to 2 do
      Write(Sum[i][j]:4);
    Writeln;
  end;
end.
