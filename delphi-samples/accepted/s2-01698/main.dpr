program MatrixMultiply;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = record
    Data: array of array of Integer;
    Rows, Cols: Integer;
    procedure Multiply(const A, B: TMatrix; var Result: TMatrix);
    procedure Print;
  end;

procedure TMatrix.Multiply(const A, B: TMatrix; var Result: TMatrix);
var
  i, j, k: Integer;
begin
  Result.Rows := A.Rows;
  Result.Cols := B.Cols;
  Result.Data := nil;
  SetLength(Result.Data, Result.Rows);
  for i := 0 to Result.Rows - 1 do
    SetLength(Result.Data[i], Result.Cols);

  for i := 0 to A.Rows - 1 do
    for j := 0 to B.Cols - 1 do
    begin
      Result.Data[i][j] := 0;
      for k := 0 to A.Cols - 1 do
        Result.Data[i][j] += A.Data[i][k] * B.Data[k][j];
    end;
end;

procedure TMatrix.Print;
var
  i, j: Integer;
begin
  for i := 0 to Rows - 1 do
  begin
    for j := 0 to Cols - 1 do
      Write(Self.Data[i][j]:5);
    Writeln;
  end;
end;

var
  A, B, C: TMatrix;
  i, j: Integer;
begin
  A.Rows := 2; A.Cols := 3;
  A.Data := nil;
  SetLength(A.Data, A.Rows);
  for i := 0 to A.Rows - 1 do
    SetLength(A.Data[i], A.Cols);
  A.Data[0][0] := 1; A.Data[0][1] := 2; A.Data[0][2] := 3;
  A.Data[1][0] := 4; A.Data[1][1] := 5; A.Data[1][2] := 6;

  B.Rows := 3; B.Cols := 2;
  B.Data := nil;
  SetLength(B.Data, B.Rows);
  for i := 0 to B.Rows - 1 do
    SetLength(B.Data[i], B.Cols);
  B.Data[0][0] := 7; B.Data[0][1] := 8;
  B.Data[1][0] := 9; B.Data[1][1] := 10;
  B.Data[2][0] := 11; B.Data[2][1] := 12;

  C.Multiply(A, B, C);
  C.Print;
end.
