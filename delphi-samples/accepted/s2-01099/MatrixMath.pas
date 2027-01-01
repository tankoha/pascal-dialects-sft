unit MatrixMath;

interface

type
  TMatrix = record
    Data: array[0..2, 0..2] of Integer;
    procedure Add(const M: TMatrix);
    procedure Multiply(const Scalar: Integer);
    procedure Print;
  end;

implementation

procedure TMatrix.Add(const M: TMatrix);
var
  I, J: Integer;
begin
  for I := 0 to 2 do
    for J := 0 to 2 do
      Data[I, J] += M.Data[I, J];
end;

procedure TMatrix.Multiply(const Scalar: Integer);
var
  I, J: Integer;
begin
  for I := 0 to 2 do
    for J := 0 to 2 do
      Data[I, J] *= Scalar;
end;

procedure TMatrix.Print;
var
  I, J: Integer;
begin
  for I := 0 to 2 do
  begin
    for J := 0 to 2 do
      Write(Data[I, J]:4);
    WriteLn;
  end;
end;

end.
