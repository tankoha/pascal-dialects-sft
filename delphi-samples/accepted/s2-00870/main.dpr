program MatrixTranspose;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TRow = record
    Data: array[0..2] of Integer;
  end;

var
  Matrix, Transposed: TList<TRow>;
  I, J: Integer;
  Row: TRow;
begin
  Matrix := TList<TRow>.Create;
  try
    // Fill the matrix
    Row.Data := [1, 2, 3]; Matrix.Add(Row);
    Row.Data := [4, 5, 6]; Matrix.Add(Row);
    Row.Data := [7, 8, 9]; Matrix.Add(Row);

    // Print original matrix
    for I := 0 to 2 do
      WriteLn(Matrix[I].Data[0], ' ', Matrix[I].Data[1], ' ', Matrix[I].Data[2]);

    // Transpose the matrix
    Transposed := TList<TRow>.Create;
    for I := 0 to 2 do
    begin
      Row.Data := [0, 0, 0];
      for J := 0 to 2 do
        Row.Data[J] := Matrix[J].Data[I];
      Transposed.Add(Row);
    end;

    // Print transposed matrix
    for I := 0 to 2 do
      WriteLn(Transposed[I].Data[0], ' ', Transposed[I].Data[1], ' ', Transposed[I].Data[2]);
  finally
    Matrix.Free;
    Transposed.Free;
  end;
end.
