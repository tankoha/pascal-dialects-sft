program TestMatrix;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, MatrixUnit;

var
  Matrix: TMatrix<Integer>;
begin
  Matrix := TMatrix<Integer>.Create(2, 3);
  Matrix.SetValue(0, 0, 1);
  Matrix.SetValue(0, 1, 2);
  Matrix.SetValue(0, 2, 3);
  Matrix.SetValue(1, 0, 4);
  Matrix.SetValue(1, 1, 5);
  Matrix.SetValue(1, 2, 6);

  WriteLn('Original Matrix:');
  Matrix.Print;

  WriteLn('Transposed Matrix:');
  Matrix.Transpose.Print;
end.
