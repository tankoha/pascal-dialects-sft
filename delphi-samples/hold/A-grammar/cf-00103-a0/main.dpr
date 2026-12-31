program MatrixParts;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrixPart = (mpDiagonal, mpAntiDiagonal, mpBorder);
  TMatrixParts = set of TMatrixPart;

function SumParts(M: array of array of Integer; Parts: TMatrixParts): Integer;
var
  Sum: Integer;
  R, C: Integer;
begin
  Sum := 0;
  for var R := 0 to 2 do
    for var C := 0 to 2 do
      if ((R = C) and (mpDiagonal in Parts)) or
         ((R + C = 2) and (mpAntiDiagonal in Parts)) or
         ((R = 0) or (R = 2) or (C = 0) or (C = 2)) and (mpBorder in Parts) then
        Sum := Sum + M[R][C];
  Result := Sum;
end;

var
  M: array of array of Integer;
  DiagonalSum, BothSum, BorderSum: Integer;
begin
  M := [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
  ];

  DiagonalSum := SumParts(M, [mpDiagonal]);
  BothSum := SumParts(M, [mpDiagonal, mpAntiDiagonal]);
  BorderSum := SumParts(M, [mpBorder]);

  WriteLn('Diagonal: ', DiagonalSum);
  WriteLn('Both diagonals: ', BothSum);
  WriteLn('Border: ', BorderSum);
end.
