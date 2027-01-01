unit MatrixMath;

interface

type
  TMatrix = record
    Data: array of array of Integer;
    Rows, Cols: Integer;

    procedure Add(const A, B: TMatrix; out Result: TMatrix);
    function Transpose: TMatrix;
  end;

implementation

{ TMatrix }

procedure TMatrix.Add(const A, B: TMatrix; out Result: TMatrix);
var
  i, j: Integer;
begin
  Result.Rows := A.Rows;
  Result.Cols := A.Cols;
  SetLength(Result.Data, Result.Rows);
  for i := 0 to Result.Rows - 1 do
    SetLength(Result.Data[i], Result.Cols);

  for i := 0 to A.Rows - 1 do
    for j := 0 to A.Cols - 1 do
      Result.Data[i][j] := A.Data[i][j] + B.Data[i][j];
end;

function TMatrix.Transpose: TMatrix;
var
  i, j: Integer;
begin
  Result.Rows := Cols;
  Result.Cols := Rows;
  SetLength(Result.Data, Result.Rows);
  for i := 0 to Result.Rows - 1 do
    SetLength(Result.Data[i], Result.Cols);

  for i := 0 to Rows - 1 do
    for j := 0 to Cols - 1 do
      Result.Data[j][i] := Data[i][j];
end;

end.
