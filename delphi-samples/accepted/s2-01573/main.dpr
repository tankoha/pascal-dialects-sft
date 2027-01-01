program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Matrix = class
  private
    FData: array of array of Integer;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetCell(Row, Col: Integer; Value: Integer);
    function GetCell(Row, Col: Integer): Integer;
    function Add(const Other: Matrix): Matrix;
    function Multiply(const Other: Matrix): Matrix;
    procedure Print;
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
  for var i := 0 to FRows - 1 do
    SetLength(FData[i], 0);
  SetLength(FData, 0);
  inherited;
end;

procedure Matrix.SetCell(Row, Col: Integer; Value: Integer);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FData[Row][Col] := Value;
end;

function Matrix.GetCell(Row, Col: Integer): Integer;
begin
  Result := FData[Row][Col];
end;

function Matrix.Add(const Other: Matrix): Matrix;
var
  ResultMatrix: Matrix;
begin
  if (FRows <> Other.FRows) or (FCols <> Other.FCols) then
    raise Exception.Create('Matrix dimensions do not match for addition');
  ResultMatrix := Matrix.Create(FRows, FCols);
  for var i := 0 to FRows - 1 do
    for var j := 0 to FCols - 1 do
      ResultMatrix.SetCell(i, j, FData[i][j] + Other.FData[i][j]);
  Result := ResultMatrix;
end;

function Matrix.Multiply(const Other: Matrix): Matrix;
var
  ResultMatrix: Matrix;
begin
  if FCols <> Other.FRows then
    raise Exception.Create('Matrix dimensions do not match for multiplication');
  ResultMatrix := Matrix.Create(FRows, Other.FCols);
  for var i := 0 to FRows - 1 do
    for var j := 0 to Other.FCols - 1 do
    begin
      ResultMatrix.SetCell(i, j, 0);
      for var k := 0 to FCols - 1 do
        ResultMatrix.SetCell(i, j, ResultMatrix.GetCell(i, j) + FData[i][k] * Other.FData[k][j]);
    end;
  Result := ResultMatrix;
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

var
  M1, M2, Sum, Product: Matrix;
begin
  M1 := Matrix.Create(2, 2);
  M1.SetCell(0, 0, 1); M1.SetCell(0, 1, 2);
  M1.SetCell(1, 0, 3); M1.SetCell(1, 1, 4);

  M2 := Matrix.Create(2, 2);
  M2.SetCell(0, 0, 5); M2.SetCell(0, 1, 6);
  M2.SetCell(1, 0, 7); M2.SetCell(1, 1, 8);

  Sum := M1.Add(M2);
  Product := M1.Multiply(M2);

  Writeln('Matrix M1:');
  M1.Print;

  Writeln('Matrix M2:');
  M2.Print;

  Writeln('Sum:');
  Sum.Print;

  Writeln('Product:');
  Product.Print;

  M1.Free;
  M2.Free;
  Sum.Free;
  Product.Free;
end.
