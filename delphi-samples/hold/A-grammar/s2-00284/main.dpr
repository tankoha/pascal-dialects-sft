program MatrixTransform;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  MatrixTransformer = class
  public
    class function TransformTo2D(const flat: TArray<Integer>; rows, cols: Integer): TArray<TArray<Integer>>;
  end;

class function MatrixTransformer.TransformTo2D(const flat: TArray<Integer>; rows, cols: Integer): TArray<TArray<Integer>>;
var
  matrix: TArray<TArray<Integer>>;
  row, col: Integer;
  i: Integer;
begin
  matrix := TArray<TArray<Integer>>.Create(rows);
  i := 0;
  for row := 0 to rows - 1 do
  begin
    matrix[row] := TArray<Integer>.Create(cols);
    for col := 0 to cols - 1 do
    begin
      matrix[row][col] := flat[i];
      Inc(i);
    end;
  end;
  TransformTo2D := matrix;
end;

var
  flatArray: TArray<Integer>;
  resultMatrix: TArray<TArray<Integer>>;
  row, col: Integer;
begin
  flatArray := [1, 2, 3, 4, 5, 6];
  resultMatrix := MatrixTransformer.TransformTo2D(flatArray, 2, 3);

  for row := 0 to 1 do
  begin
    for col := 0 to 2 do
      Write(resultMatrix[row][col]:4);
    Writeln;
  end;
end.
