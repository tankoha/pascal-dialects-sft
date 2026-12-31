program MatrixTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  private
    FData: array of array of Integer;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetValue(Row, Col: Integer; Value: Integer);
    function Transpose: Matrix;
    procedure Print;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
var
  R, C: Integer;
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
  for R := 0 to Rows - 1 do
    for C := 0 to Cols - 1 do
      FData[R, C] := 0;
end;

destructor Matrix.Destroy;
begin
  // No explicit cleanup needed for arrays
  inherited;
end;

procedure Matrix.SetValue(Row, Col: Integer; Value: Integer);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FData[Row, Col] := Value;
end;

function Matrix.Transpose: Matrix;
var
  ResultMatrix: Matrix;
  R, C: Integer;
begin
  ResultMatrix := Matrix.Create(FCols, FRows);
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      ResultMatrix.SetValue(C, R, FData[R, C]);
  Result := ResultMatrix;
end;

procedure Matrix.Print;
var
  R, C: Integer;
begin
  for R := 0 to FRows - 1 do
  begin
    for C := 0 to FCols - 1 do
      Write(FData[R, C]:4);
    Writeln;
  end;
end;

var
  Mat, Transposed: Matrix;
begin
  Mat := Matrix.Create(3, 4);
  try
    Mat.SetValue(0, 0, 1); Mat.SetValue(0, 1, 2); Mat.SetValue(0, 2, 3); Mat.SetValue(0, 3, 4);
    Mat.SetValue(1, 0, 5); Mat.SetValue(1, 1, 6); Mat.SetValue(1, 2, 7); Mat.SetValue(1, 3, 8);
    Mat.SetValue(2, 0, 9); Mat.SetValue(2, 1, 10); Mat.SetValue(2, 2, 11); Mat.SetValue(2, 3, 12);

    Writeln('Original Matrix:');
    Mat.Print;

    Transposed := Mat.Transpose;
    try
      Writeln('Transposed Matrix:');
      Transposed.Print;
    finally
      Transposed.Free;
    end;
  finally
    Mat.Free;
  end;
end.
