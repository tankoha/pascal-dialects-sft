program TestMatrix;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, MatrixMath;

var
  M1, M2, Result: TMatrix;
begin
  M1.Data := [[1, 2, 3], [4, 5, 6], [7, 8, 9]];
  M2.Data := [[9, 8, 7], [6, 5, 4], [3, 2, 1]];

  Result := M1;
  Result.Add(M2);
  Result.Multiply(2);

  Result.Print;
end.
