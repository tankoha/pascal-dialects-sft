program TransposeMatrix;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrixOp = (moIdentity, moTranspose, moAdd, moMultiply);

var
  matrix: array[1..3, 1..3] of Integer;
  transpose: array[1..3, 1..3] of Integer;
  I, J: Integer;
begin
  matrix[1, 1] := 1; matrix[1, 2] := 2; matrix[1, 3] := 3;
  matrix[2, 1] := 4; matrix[2, 2] := 5; matrix[2, 3] := 6;
  matrix[3, 1] := 7; matrix[3, 2] := 8; matrix[3, 3] := 9;

  for I := 1 to 3 do
    for J := 1 to 3 do
      transpose[J, I] := matrix[I, J];

  for I := 1 to 3 do
  begin
    for J := 1 to 3 do
      Write(transpose[I, J]:4);
    Writeln;
  end;
end.
