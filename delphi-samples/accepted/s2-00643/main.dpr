program MatrixRotation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = record
    A11, A12, A21, A22: Integer;
  end;

function Rotate90(const M: TMatrix): TMatrix;
begin
  Result.A11 := M.A21;
  Result.A12 := M.A11;
  Result.A21 := M.A22;
  Result.A22 := M.A12;
end;

var
  M: TMatrix;
begin
  M.A11 := 1; M.A12 := 2; M.A21 := 3; M.A22 := 4;
  M := Rotate90(M);
  WriteLn(M.A11, ' ', M.A12, ' ', M.A21, ' ', M.A22);
end.
