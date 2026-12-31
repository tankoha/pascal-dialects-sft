program MatrixMultiplication;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Matrix<T> = class
  private
    FData: array[0..1, 0..1] of T;
  public
    class function Multiply(A, B: Matrix<T>): Matrix<T>;
    procedure SetData(Row, Col: Integer; Value: T);
    function GetData(Row, Col: Integer): T;
  end;

{ Matrix<T> }

class function Matrix<T>.Multiply(A, B: Matrix<T>): Matrix<T>;
var
  i, j, k: Integer;
  Sum: T;
  TempMatrix: Matrix<T>;
begin
  TempMatrix := Matrix<T>.Create;
  try
    for i := 0 to 1 do
      for j := 0 to 1 do
      begin
        Sum := Default(T);
        for k := 0 to 1 do
          Sum := Sum + (A.GetData(i, k) * B.GetData(k, j));
        TempMatrix.SetData(i, j, Sum);
      end;
    Result := TempMatrix;
  finally
    TempMatrix.Free;
  end;
end;

procedure Matrix<T>.SetData(Row, Col: Integer; Value: T);
begin
  FData[Row, Col] := Value;
end;

function Matrix<T>.GetData(Row, Col: Integer): T;
begin
  Result := FData[Row, Col];
end;

{ Main }

var
  IntMatrix1, IntMatrix2: Matrix<Integer>;
  StrMatrix1: Matrix<String>;
  ResultMatrix: Matrix<Integer>;
  i, j: Integer;
begin
  IntMatrix1 := Matrix<Integer>.Create;
  IntMatrix2 := Matrix<Integer>.Create;
  StrMatrix1 := Matrix<String>.Create;

  try
    // Initialize IntMatrix1
    IntMatrix1.SetData(0, 0, 1);
    IntMatrix1.SetData(0, 1, 2);
    IntMatrix1.SetData(1, 0, 3);
    IntMatrix1.SetData(1, 1, 4);

    // Initialize IntMatrix2
    IntMatrix2.SetData(0, 0, 5);
    IntMatrix2.SetData(0, 1, 6);
    IntMatrix2.SetData(1, 0, 7);
    IntMatrix2.SetData(1, 1, 8);

    // Multiply IntMatrix1 and IntMatrix2
    Writeln('Multiplying two integer matrices:');
    ResultMatrix := Matrix<Integer>.Multiply(IntMatrix1, IntMatrix2);
    for i := 0 to 1 do
      for j := 0 to 1 do
        Writeln('Result[', i, ', ', j, '] = ', ResultMatrix.GetData(i, j));

    // Initialize StrMatrix1
    StrMatrix1.SetData(0, 0, 'A');
    StrMatrix1.SetData(0, 1, 'B');
    StrMatrix1.SetData(1, 0, 'C');
    StrMatrix1.SetData(1, 1, 'D');

    // Attempt to multiply IntMatrix1 and StrMatrix1 (should raise an exception)
    Writeln('Attempting to multiply an integer matrix with a string matrix:');
    try
      ResultMatrix := Matrix<Integer>.Multiply(IntMatrix1, StrMatrix1);
      Writeln('Multiplication succeeded (unexpected)');
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;
  finally
    IntMatrix1.Free;
    IntMatrix2.Free;
    StrMatrix1.Free;
    ResultMatrix.Free;
  end;
end.
