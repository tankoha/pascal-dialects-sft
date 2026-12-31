program MatrixPrint;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = array of array of Integer;

function Transpose(const Matrix: TMatrix; Rows, Cols: Integer): TMatrix;
var
  ResultMatrix: TMatrix;
  i, j: Integer;
begin
  SetLength(ResultMatrix, Cols, Rows);
  for i := 0 to Rows - 1 do
    for j := 0 to Cols - 1 do
      ResultMatrix[j, i] := Matrix[i, j];
  Result := ResultMatrix;
end;

var
  data: TMatrix;
  transposed: TMatrix;
  rows, cols: Integer;
  i, j: Integer;
begin
  rows := 2;
  cols := 3;
  SetLength(data, rows, cols);

  data[0, 0] := 1; data[0, 1] := 2; data[0, 2] := 3;
  data[1, 0] := 4; data[1, 1] := 5; data[1, 2] := 6;

  // Print original matrix
  for i := 0 to rows - 1 do
  begin
    for j := 0 to cols - 1 do
      Write(data[i, j]:4);
    Writeln;
  end;

  // Transpose and print
  transposed := Transpose(data, rows, cols);
  for i := 0 to cols - 1 do
  begin
    for j := 0 to rows - 1 do
      Write(transposed[i, j]:4);
    Writeln;
  end;
end.
