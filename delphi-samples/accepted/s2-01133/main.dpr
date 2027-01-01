program MatrixMultiplication;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IncompatibleMatrixDimensionsException = class(Exception);

  Matrix<T> = class
  private
    FData: array of array of T;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    class function Multiply(M1, M2: Matrix<T>): Matrix<T>;
  end;

{ Matrix<T> }

constructor Matrix<T>.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
end;

destructor Matrix<T>.Destroy;
begin
  // No explicit cleanup needed for arrays in Delphi
  inherited;
end;

class function Matrix<T>.Multiply(M1, M2: Matrix<T>): Matrix<T>;
var
  ResultMatrix: Matrix<T>;
  i, j, k: Integer;
begin
  if M1.FCols <> M2.FRows then
    raise IncompatibleMatrixDimensionsException.Create('Matrices cannot be multiplied: incompatible dimensions.');

  ResultMatrix := Matrix<T>.Create(M1.FRows, M2.FCols);
  for i := 0 to M1.FRows - 1 do
  begin
    for j := 0 to M2.FCols - 1 do
    begin
      ResultMatrix.FData[i, j] := Default(T);
      for k := 0 to M1.FCols - 1 do
        ResultMatrix.FData[i, j] := ResultMatrix.FData[i, j] + (M1.FData[i, k] * M2.FData[k, j]);
    end;
  end;
  Result := ResultMatrix;
end;

var
  M1, M2, ResultMatrix: Matrix<Integer>;
  i, j: Integer;
begin
  M1 := Matrix<Integer>.Create(2, 2);
  try
    M1.FData[0, 0] := 1; M1.FData[0, 1] := 2;
    M1.FData[1, 0] := 3; M1.FData[1, 1] := 4;

    M2 := Matrix<Integer>.Create(2, 2);
    try
      M2.FData[0, 0] := 5; M2.FData[0, 1] := 6;
      M2.FData[1, 0] := 7; M2.FData[1, 1] := 8;

      ResultMatrix := Matrix<Integer>.Multiply(M1, M2);
      try
        for i := 0 to ResultMatrix.FRows - 1 do
        begin
          for j := 0 to ResultMatrix.FCols - 1 do
            Write(ResultMatrix.FData[i, j]:6);
          Writeln;
        end;
      except
        on E: IncompatibleMatrixDimensionsException do
          Writeln('Error: ', E.Message);
      end;
    finally
      M2.Free;
    end;
  finally
    M1.Free;
  end;
  ResultMatrix.Free;
end.
