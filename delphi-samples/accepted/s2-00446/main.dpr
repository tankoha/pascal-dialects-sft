program TransposeMatrixExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  private
    FRows, FCols: Integer;
    FData: array of array of Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetElement(Row, Col: Integer; Value: Integer);
    procedure Print; virtual;
  end;

  TransposeMatrix = class(Matrix)
  public
    constructor Create(Original: Matrix);
    procedure Print; override;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows);
  for var i := 0 to Rows - 1 do
    SetLength(FData[i], Cols);
end;

destructor Matrix.Destroy;
begin
  for var i := 0 to Length(FData) - 1 do
    SetLength(FData[i], 0);
  SetLength(FData, 0);
  inherited;
end;

procedure Matrix.SetElement(Row, Col: Integer; Value: Integer);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FData[Row][Col] := Value;
end;

procedure Matrix.Print;
begin
  for var i := 0 to FRows - 1 do
  begin
    for var j := 0 to FCols - 1 do
      Write(FData[i][j]:4);
    Writeln;
  end;
end;

{ TransposeMatrix }

constructor TransposeMatrix.Create(Original: Matrix);
begin
  inherited Create(Original.FCols, Original.FRows);
  for var i := 0 to Original.FRows - 1 do
    for var j := 0 to Original.FCols - 1 do
      SetElement(j, i, Original.FData[i][j]);
end;

procedure TransposeMatrix.Print;
begin
  inherited;
end;

var
  Original, Transposed: Matrix;
begin
  Original := Matrix.Create(3, 3);
  try
    Original.SetElement(0, 0, 1); Original.SetElement(0, 1, 2); Original.SetElement(0, 2, 3);
    Original.SetElement(1, 0, 4); Original.SetElement(1, 1, 5); Original.SetElement(1, 2, 6);
    Original.SetElement(2, 0, 7); Original.SetElement(2, 1, 8); Original.SetElement(2, 2, 9);

    Transposed := TransposeMatrix.Create(Original);
    try
      Writeln('Transposed Matrix:');
      Transposed.Print;
    finally
      Transposed.Free;
    end;
  finally
    Original.Free;
  end;
end.
