program MatrixTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, MatrixMath;

var
  A, B, Sum, Transposed: TMatrix;
  i, j: Integer;
begin
  A.Rows := 2; A.Cols := 3;
  SetLength(A.Data, A.Rows);
  for i := 0 to A.Rows - 1 do
    SetLength(A.Data[i], A.Cols);
  A.Data[0][0] := 1; A.Data[0][1] := 2; A.Data[0][2] := 3;
  A.Data[1][0] := 4; A.Data[1][1] := 5; A.Data[1][2] := 6;

  B.Rows := 2; B.Cols := 3;
  SetLength(B.Data, B.Rows);
  for i := 0 to B.Rows - 1 do
    SetLength(B.Data[i], B.Cols);
  B.Data[0][0] := 1; B.Data[0][1] := 1; B.Data[0][2] := 1;
  B.Data[1][0] := 1; B.Data[1][1] := 1; B.Data[1][2] := 1;

  Sum.Add(A, B, Sum);
  Writeln('Sum:');
  for i := 0 to Sum.Rows - 1 do
  begin
    for j := 0 to Sum.Cols - 1 do
      Write(Sum.Data[i][j]:4);
    Writeln;
  end;

  Transposed := Sum.Transpose;
  Writeln('Transposed:');
  for i := 0 to Transposed.Rows - 1 do
  begin
    for j := 0 to Transposed.Cols - 1 do
      Write(Transposed.Data[i][j]:4);
    Writeln;
  end;
end.
