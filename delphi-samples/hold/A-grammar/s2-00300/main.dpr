program TestTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, MatrixTools;

var
  Matrix: array of array of Integer;
  Transposed: array of array of Integer;
  Invalid: array of Boolean;
  I, J: Integer;
begin
  Matrix := array of array of Integer.Create(3);
  Matrix[0] := array of Integer.Create(2);
  Matrix[1] := array of Integer.Create(2);
  Matrix[2] := array of Integer.Create(2);

  Matrix[0][0] := 1; Matrix[0][1] := 2;
  Matrix[1][0] := 3; Matrix[1][1] := 4;
  Matrix[2][0] := 5; Matrix[2][1] := 6;

  Transposed := TMatrixTools.Transpose(Matrix);
  Invalid := TMatrixTools.GetInvalidPositions(Matrix);

  for I := 0 to Length(Transposed) - 1 do
  begin
    for J := 0 to Length(Transposed[I]) - 1 do
      Write(Transposed[I][J]:4);
    Writeln;
  end;

  Matrix[0].Free;
  Matrix[1].Free;
  Matrix[2].Free;
  Matrix.Free;
  Transposed[0].Free;
  Transposed[1].Free;
  Transposed.Free;
  Invalid.Free;
end.
