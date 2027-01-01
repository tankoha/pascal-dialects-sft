unit MatrixUnit;

interface

uses
  System.Generics.Defaults;

type
  TMatrix<T> = record
  private
    FData: array of array of T;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    procedure SetValue(Row, Col: Integer; const Value: T);
    function GetValue(Row, Col: Integer): T;
    function Transpose: TMatrix<T>;
    procedure Print;
  end;

implementation

{ TMatrix<T> }

constructor TMatrix<T>.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows);
  for var i := 0 to Rows - 1 do
    SetLength(FData[i], Cols);
end;

procedure TMatrix<T>.SetValue(Row, Col: Integer; const Value: T);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FData[Row][Col] := Value;
end;

function TMatrix<T>.GetValue(Row, Col: Integer): T;
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    Result := FData[Row][Col];
end;

function TMatrix<T>.Transpose: TMatrix<T>;
var
  Transposed: TMatrix<T>;
  i, j: Integer;
begin
  Transposed := TMatrix<T>.Create(FCols, FRows);
  for i := 0 to FRows - 1 do
    for j := 0 to FCols - 1 do
      Transposed.SetValue(j, i, FData[i][j]);
  Result := Transposed;
end;

procedure TMatrix<T>.Print;
var
  i, j: Integer;
begin
  for i := 0 to FRows - 1 do
  begin
    for j := 0 to FCols - 1 do
      Write(FData[i][j]:4);
    Writeln;
  end;
end;

end.
