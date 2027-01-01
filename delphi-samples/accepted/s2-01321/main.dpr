program MatrixTotals;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = array[0..1, 0..1] of Integer;

var
  M: TMatrix;
  RowSum, ColSum: array[0..1] of Integer;
  I, J: Integer;
begin
  for I := 0 to 1 do
    for J := 0 to 1 do
      ReadLn(M[I, J]);

  for I := 0 to 1 do
    RowSum[I] := M[I, 0] + M[I, 1];

  for J := 0 to 1 do
    ColSum[J] := M[0, J] + M[1, J];

  Writeln('    Col 0    Col 1');
  Writeln('Row 0   ', RowSum[0]:5, '    ', ColSum[0]:5);
  Writeln('Row 1   ', RowSum[1]:5, '    ', ColSum[1]:5);
end.
