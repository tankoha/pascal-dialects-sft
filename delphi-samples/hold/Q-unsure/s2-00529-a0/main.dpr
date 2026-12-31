program MatrixTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Matrix = class
  private
    FData: TList<TList<Integer>>;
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
  Row: Integer;
begin
  FData := TList<TList<Integer>>.Create;
  for Row := 0 to Rows - 1 do
    FData.Add(TList<Integer>.Create(Cols));
end;

destructor Matrix.Destroy;
var
  Row: TList<Integer>;
begin
  for Row in FData do
    Row.Free;
  FData.Free;
  inherited;
end;

procedure Matrix.SetValue(Row, Col: Integer; Value: Integer);
begin
  if (Row >= 0) and (Row < FData.Count) and (Col >= 0) and (Col < FData[Row].Count) then
    FData[Row][Col] := Value;
end;

function Matrix.Transpose: Matrix;
var
  ResultMatrix: Matrix;
  R, C: Integer;
begin
  ResultMatrix := Matrix.Create(FData[0].Count, FData.Count);
  for R := 0 to FData.Count - 1 do
    for C := 0 to FData[R].Count - 1 do
      ResultMatrix.SetValue(C, R, FData[R][C]);
  Result := ResultMatrix;
end;

procedure Matrix.Print;
var
  R, C: Integer;
begin
  for R := 0 to FData.Count - 1 do
  begin
    for C := 0 to FData[R].Count - 1 do
      Write(FData[R][C]:4);
    Writeln;
  end;
end;

var
  Mat: Matrix;
begin
  Mat := Matrix.Create(3, 4);
  try
    Mat.SetValue(0, 0, 1); Mat.SetValue(0, 1, 2); Mat.SetValue(0, 2, 3); Mat.SetValue(0, 3, 4);
    Mat.SetValue(1, 0, 5); Mat.SetValue(1, 1, 6); Mat.SetValue(1, 2, 7); Mat.SetValue(1, 3, 8);
    Mat.SetValue(2, 0, 9); Mat.SetValue(2, 1, 10); Mat.SetValue(2, 2, 11); Mat.SetValue(2, 3, 12);

    Writeln('Original Matrix:');
    Mat.Print;

    Writeln('Transposed Matrix:');
    Mat.Transpose.Print;
  finally
    Mat.Free;
  end;
end.
