program MatrixOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Math;

type
  TMatrix2D = array of array of Integer;

  IMatrix = interface
    function Multiply(const A, B: TMatrix2D): TMatrix2D;
  end;

  TMatrixImpl = class(TInterfacedObject, IMatrix)
  public
    function Multiply(const A, B: TMatrix2D): TMatrix2D;
  end;

function TMatrixImpl.Multiply(const A, B: TMatrix2D): TMatrix2D;
var
  I, J, K: Integer;
  C: TMatrix2D;
begin
  if (Length(A) = 0) or (Length(B) = 0) or (Length(A[0]) <> Length(B)) then
    raise Exception.Create('Matrix dimensions do not match');

  SetLength(C, Length(A), Length(B[0]));
  for I := 0 to Length(A) - 1 do
    for J := 0 to Length(B[0]) - 1 do
    begin
      C[I, J] := 0;
      for K := 0 to Length(B) - 1 do
        C[I, J] := C[I, J] + A[I, K] * B[K, J];
    end;

  Result := C;
end;

var
  A, B, C: TMatrix2D;
  Impl: IMatrix;
begin
  SetLength(A, 2, 2);
  A[0, 0] := 1; A[0, 1] := 2;
  A[1, 0] := 3; A[1, 1] := 4;

  SetLength(B, 2, 2);
  B[0, 0] := 5; B[0, 1] := 6;
  B[1, 0] := 7; B[1, 1] := 8;

  Impl := TMatrixImpl.Create;
  try
    C := Impl.Multiply(A, B);
    for var I := 0 to High(C) do
      for var J := 0 to High(C[I]) do
        Write(C[I, J]:4);
    Writeln;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
