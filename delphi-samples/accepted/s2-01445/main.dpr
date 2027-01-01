program MatrixAddition;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EMatrixSizeMismatch = class(Exception);
  TMatrix = array of array of Integer;

  TMatrixUtils = class
  public
    class function Add(A, B: TMatrix): TMatrix; static;
  end;

{ TMatrixUtils }

class function TMatrixUtils.Add(A, B: TMatrix): TMatrix;
var
  ResultMatrix: TMatrix;
  i, j: Integer;
begin
  if (Length(A) <> Length(B)) or (Length(A[0]) <> Length(B[0])) then
    raise EMatrixSizeMismatch.Create('Matrix size mismatch');
  SetLength(ResultMatrix, Length(A));
  for i := 0 to Length(A) - 1 do
  begin
    SetLength(ResultMatrix[i], Length(A[0]));
    for j := 0 to Length(A[0]) - 1 do
      ResultMatrix[i][j] := A[i][j] + B[i][j];
  end;
  Result := ResultMatrix;
end;

var
  MatrixA: TMatrix;
  MatrixB: TMatrix;
  ResultMatrix: TMatrix;
  i: Integer;
begin
  // 3x3行列A
  SetLength(MatrixA, 3);
  MatrixA[0] := [1, 2, 3];
  MatrixA[1] := [4, 5, 6];
  MatrixA[2] := [7, 8, 9];

  // 3x3行列B
  SetLength(MatrixB, 3);
  MatrixB[0] := [9, 8, 7];
  MatrixB[1] := [6, 5, 4];
  MatrixB[2] := [3, 2, 1];

  try
    ResultMatrix := TMatrixUtils.Add(MatrixA, MatrixB);
    for i := 0 to Length(ResultMatrix) - 1 do
      WriteLn(ResultMatrix[i][0], ' ', ResultMatrix[i][1], ' ', ResultMatrix[i][2]);
  except
    on E: EMatrixSizeMismatch do
      Writeln('Error: ', E.Message);
  end;
end.
