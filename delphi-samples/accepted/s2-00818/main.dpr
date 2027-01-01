program MatrixDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  public
    Data: array of array of Integer;
    constructor Create(Rows, Cols: Integer);
    procedure Print;
    destructor Destroy; override;
  end;

  DiagonalMatrix = class(Matrix)
  public
    constructor Create(Value: Integer; Size: Integer);
    procedure FillDiagonal(Value: Integer);
  end;

var
  Matrix1: Matrix;
  Matrix2: DiagonalMatrix;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
var
  R, C: Integer;
begin
  SetLength(Data, Rows);
  for R := 0 to Rows - 1 do
  begin
    SetLength(Data[R], Cols);
    for C := 0 to Cols - 1 do
      Data[R][C] := 0;
  end;
end;

destructor Matrix.Destroy;
var
  R: Integer;
begin
  for R := 0 to High(Data) do
    SetLength(Data[R], 0);
  SetLength(Data, 0);
  inherited;
end;

procedure Matrix.Print;
var
  R, C: Integer;
begin
  for R := 0 to High(Data) do
  begin
    for C := 0 to High(Data[R]) do
      Write(Data[R][C]:4);
    WriteLn;
  end;
end;

{ DiagonalMatrix }

constructor DiagonalMatrix.Create(Value: Integer; Size: Integer);
begin
  inherited Create(Size, Size);
  FillDiagonal(Value);
end;

procedure DiagonalMatrix.FillDiagonal(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to High(Data) do
    Data[I][I] := Value;
end;

begin
  Matrix1 := Matrix.Create(2, 3);
  try
    Matrix1.Data[0][0] := 1; Matrix1.Data[0][1] := 2; Matrix1.Data[0][2] := 3;
    Matrix1.Data[1][0] := 4; Matrix1.Data[1][1] := 5; Matrix1.Data[1][2] := 6;
    Matrix1.Print;
  finally
    Matrix1.Free;
  end;

  Matrix2 := DiagonalMatrix.Create(7, 3);
  try
    Matrix2.Print;
  finally
    Matrix2.Free;
  end;
end.
