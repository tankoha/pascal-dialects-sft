program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Matrix = class
  private
    FData: array of array of Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    function Add(const Other: Matrix): Matrix;
    function Multiply(Scalar: Integer): Matrix;
    procedure Print;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
var
  I, J: Integer;
begin
  SetLength(FData, Rows, Cols);
  for I := 0 to Rows - 1 do
    for J := 0 to Cols - 1 do
      FData[I, J] := 0;
end;

destructor Matrix.Destroy;
begin
  // No explicit cleanup needed for managed arrays
  inherited;
end;

function Matrix.Add(const Other: Matrix): Matrix;
var
  ResultMatrix: Matrix;
  I, J: Integer;
begin
  ResultMatrix := Matrix.Create(Length(FData), Length(FData[0]));
  for I := 0 to Length(FData) - 1 do
    for J := 0 to Length(FData[0]) - 1 do
      ResultMatrix.FData[I, J] := FData[I, J] + Other.FData[I, J];
  Result := ResultMatrix;
end;

function Matrix.Multiply(Scalar: Integer): Matrix;
var
  ResultMatrix: Matrix;
  I, J: Integer;
begin
  ResultMatrix := Matrix.Create(Length(FData), Length(FData[0]));
  for I := 0 to Length(FData) - 1 do
    for J := 0 to Length(FData[0]) - 1 do
      ResultMatrix.FData[I, J] := FData[I, J] * Scalar;
  Result := ResultMatrix;
end;

procedure Matrix.Print;
var
  I, J: Integer;
  Line: string;
begin
  for I := 0 to Length(FData) - 1 do
  begin
    Line := '';
    for J := 0 to Length(FData[0]) - 1 do
      Line := Line + FData[I, J].ToString + ' ';
    Writeln(Line.Trim);
  end;
end;

var
  M1, M2, ResultMatrix: Matrix;
begin
  M1 := Matrix.Create(2, 2);
  M1.FData[0, 0] := 1; M1.FData[0, 1] := 2;
  M1.FData[1, 0] := 3; M1.FData[1, 1] := 4;

  M2 := Matrix.Create(2, 2);
  M2.FData[0, 0] := 5; M2.FData[0, 1] := 6;
  M2.FData[1, 0] := 7; M2.FData[1, 1] := 8;

  ResultMatrix := M1.Add(M2);
  ResultMatrix.Print;

  M1.Free;
  M2.Free;
  ResultMatrix.Free;
end.
