program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  private
    FData: array of array of Double;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    function Add(const A, B: Matrix): Matrix;
    function Multiply(Scalar: Double): Matrix;
    function ToString: string;
  end;

  SquareMatrix = class(Matrix)
  public
    function Determinant: Double;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
var
  I: Integer;
begin
  SetLength(FData, Rows, Cols);
  for I := 0 to Rows - 1 do
    FillChar(FData[I][0], Cols * SizeOf(Double), 0);
end;

destructor Matrix.Destroy;
begin
  // Data is freed automatically by SetLength
end;

function Matrix.Add(const A, B: Matrix): Matrix;
var
  I, J: Integer;
  Result: Matrix;
begin
  Result := Matrix.Create(Length(A.FData), Length(A.FData[0]));
  for I := 0 to Length(A.FData) - 1 do
    for J := 0 to Length(A.FData[0]) - 1 do
      Result.FData[I][J] := A.FData[I][J] + B.FData[I][J];
  Add(Result);
end;

function Matrix.Multiply(Scalar: Double): Matrix;
var
  I, J: Integer;
  Result: Matrix;
begin
  Result := Matrix.Create(Length(FData), Length(FData[0]));
  for I := 0 to Length(FData) - 1 do
    for J := 0 to Length(FData[0]) - 1 do
      Result.FData[I][J] := FData[I][J] * Scalar;
  Multiply(Result);
end;

function Matrix.ToString: string;
var
  I, J: Integer;
  S: string;
begin
  S := '';
  for I := 0 to Length(FData) - 1 do
  begin
    for J := 0 to Length(FData[0]) - 1 do
    begin
      if J > 0 then S := S + ' ';
      S := S + Format('%.2f', [FData[I][J]]);
    end;
    S := S + LineEnding;
  end;
  Result := S;
end;

{ SquareMatrix }

function SquareMatrix.Determinant: Double;
begin
  Result := FData[0][0] * FData[1][1] - FData[0][1] * FData[1][0];
end;

var
  A, B, C, D: Matrix;
  Scalar: Double;
begin
  // Create two 2x2 matrices
  A := Matrix.Create(2, 2);
  A.FData[0][0] := 1; A.FData[0][1] := 2;
  A.FData[1][0] := 3; A.FData[1][1] := 4;

  B := Matrix.Create(2, 2);
  B.FData[0][0] := 5; B.FData[0][1] := 6;
  B.FData[1][0] := 7; B.FData[1][1] := 8;

  C := A.Add(B);
  D := C.Multiply(2);

  Writeln('Resulting matrix:');
  Writeln(D.ToString);
  Writeln('Determinant: ', SquareMatrix(D).Determinant:0:2);
end.
