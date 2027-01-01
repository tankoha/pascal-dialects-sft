program MatrixTranspose;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrixRow = record
    A, B: Integer;
  end;

var
  Matrix: TList<TMatrixRow>;
  Transposed: TList<TMatrixRow>;
  Row: TMatrixRow;
begin
  Matrix := TList<TMatrixRow>.Create;
  Transposed := TList<TMatrixRow>.Create;
  try
    Row.A := 1; Row.B := 2; Matrix.Add(Row);
    Row.A := 3; Row.B := 4; Matrix.Add(Row);

    // Print original matrix
    Writeln('Original matrix:');
    for Row in Matrix do
      Writeln(Row.A, ' ', Row.B);

    // Compute and print transposed matrix
    Writeln('Transposed matrix:');
    for Row in Matrix do
    begin
      var TransposedRow: TMatrixRow;
      TransposedRow.A := Row.B;
      TransposedRow.B := Row.A;
      Transposed.Add(TransposedRow);
      Writeln(TransposedRow.A, ' ', TransposedRow.B);
    end;

  finally
    Matrix.Free;
    Transposed.Free;
  end;
end.
