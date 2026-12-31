program MatrixMultiplication;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrixError = class(Exception);
  TMatrixOperations = class
  public
    class function Multiply(const A, B: array of array of Integer): array of array of Integer;
  end;

{ TMatrixOperations }

class function TMatrixOperations.Multiply(const A, B: array of array of Integer): array of array of Integer;
var
  ResultMatrix: array of array of Integer;
  i, j, k: Integer;
  sum: Integer;
begin
  if Length(A) = 0 or Length(B) = 0 or Length(A[0]) <> Length(B) then
    raise TMatrixError.Create('Matrices cannot be multiplied due to incompatible dimensions.');

  SetLength(ResultMatrix, Length(A));
  for i := 0 to Length(A) - 1 do
  begin
    SetLength(ResultMatrix[i], Length(B[0]));
    for j := 0 to Length(B[0]) - 1 do
    begin
      sum := 0;
      for k := 0 to Length(B) - 1 do
        sum := sum + A[i][k] * B[k][j];
      ResultMatrix[i][j] := sum;
    end;
  end;
  Result := ResultMatrix;
end;

var
  A, B: array of array of Integer;
  ResultMatrix: array of array of Integer;
  i, j: Integer;
begin
  SetLength(A, 2);
  SetLength(A[0], 3);
  A[0] := [1, 2, 3];
  A[1] := [4, 5, 6];

  SetLength(B, 3);
  SetLength(B[0], 2);
  B[0] := [1, 2];
  B[1] := [3, 4];
  B[2] := [5, 6];

  try
    ResultMatrix := TMatrixOperations.Multiply(A, B);
    for i := 0 to Length(ResultMatrix) - 1 do
    begin
      for j := 0 to Length(ResultMatrix[i]) - 1 do
        Write(ResultMatrix[i][j]:4);
      Writeln;
    end;
  except
    on E: TMatrixError do
      Writeln('Error: ', E.Message);
  end;
end.
