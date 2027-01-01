program MatrixTranspose;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Matrix: array of array of string;
  Rows, Cols: Integer;
  R, C: Integer;
  Row, Col: Integer;
begin
  Rows := 3;
  Cols := 3;
  SetLength(Matrix, Rows, Cols);

  // fill Matrix here
  Matrix[0][0] := 'A'; Matrix[0][1] := 'B'; Matrix[0][2] := 'C';
  Matrix[1][0] := 'D'; Matrix[1][1] := 'E'; Matrix[1][2] := 'F';
  Matrix[2][0] := 'G'; Matrix[2][1] := 'H'; Matrix[2][2] := 'I';

  // print Matrix
  for R := 0 to Rows - 1 do
  begin
    for C := 0 to Cols - 1 do
    begin
      if C > 0 then Write(' ');
      Write(Matrix[R][C]);
    end;
    Writeln;
  end;

  // transpose Matrix and print
  for R := 0 to Rows - 1 do
  begin
    for C := 0 to Cols - 1 do
    begin
      if C > 0 then Write(' ');
      Write(Matrix[C][R]);
    end;
    Writeln;
  end;
end.
