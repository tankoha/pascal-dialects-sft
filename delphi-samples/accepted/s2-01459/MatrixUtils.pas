unit MatrixUtils;

interface

type
  TMatrix3x3 = record
    Row1, Row2, Row3: array[0..2] of Integer;
  end;

function Determinant(M: TMatrix3x3): Integer;

implementation

function Determinant(M: TMatrix3x3): Integer;
var
  Sum1, Sum2: Integer;
begin
  Sum1 := M.Row1[0] * M.Row2[1] * M.Row3[2] + M.Row1[1] * M.Row2[2] * M.Row3[0] + M.Row1[2] * M.Row2[0] * M.Row3[1];
  Sum2 := M.Row1[2] * M.Row2[1] * M.Row3[0] + M.Row1[1] * M.Row2[0] * M.Row3[2] + M.Row1[0] * M.Row2[2] * M.Row3[1];
  Result := Sum1 - Sum2;
end;

end.
