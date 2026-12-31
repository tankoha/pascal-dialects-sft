unit MatrixTools;

interface

uses
  System.SysUtils;

type
  TMatrixTools = class
  public
    class function Transpose(const Matrix: array of array of Integer): array of array of Integer;
    class function GetInvalidPositions(const Matrix: array of array of Integer): array of Boolean;
  end;

implementation

{ TMatrixTools }

class function TMatrixTools.Transpose(const Matrix: array of array of Integer): array of array of Integer;
var
  Rows, Cols: Integer;
  Transposed: array of array of Integer;
  I, J: Integer;
begin
  if Length(Matrix) = 0 then
  begin
    Result := nil;
    Exit;
  end;

  Rows := Length(Matrix);
  Cols := Length(Matrix[0]);
  Transposed := array of array of Integer.Create(Cols);
  for J := 0 to Cols - 1 do
  begin
    Transposed[J] := array of Integer.Create(Rows);
    for I := 0 to Rows - 1 do
      Transposed[J][I] := Matrix[I][J];
  end;

  Result := Transposed;
end;

class function TMatrixTools.GetInvalidPositions(const Matrix: array of array of Integer): array of Boolean;
var
  Rows, Cols: Integer;
  Invalid: array of Boolean;
  I, J: Integer;
begin
  if Length(Matrix) = 0 then
  begin
    Result := nil;
    Exit;
  end;

  Rows := Length(Matrix);
  Cols := Length(Matrix[0]);
  Invalid := array of Boolean.Create(Rows * Cols);
  for I := 0 to Rows * Cols - 1 do
    Invalid[I] := False;

  Result := Invalid;
end;

end.
