program TestMatrixUtils;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, MatrixUtils;

var
  M: TMatrix3x3;
begin
  M.Row1[0] := 1; M.Row1[1] := 2; M.Row1[2] := 3;
  M.Row2[0] := 4; M.Row2[1] := 5; M.Row2[2] := 6;
  M.Row3[0] := 7; M.Row3[1] := 8; M.Row3[2] := 9;

  Writeln('Determinant: ', Determinant(M));
end.
