program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = record
    Data: array[0..1, 0..1] of Double;
    class function Add(const A, B: TMatrix): TMatrix; static;
    class function Multiply(const A, B: TMatrix): TMatrix; static;
  end;

  TMatrixException = class(Exception);

{ TMatrix }

class function TMatrix.Add(const A, B: TMatrix): TMatrix; static;
var
  SumMatrix: TMatrix;
  I, J: Integer;
begin
  if (Length(A.Data) <> Length(B.Data)) or (Length(A.Data[0]) <> Length(B.Data[0])) then
    raise TMatrixException.Create('Matrix size mismatch');
  SumMatrix.Data := A.Data;
  for I := 0 to 1 do
    for J := 0 to 1 do
      SumMatrix.Data[I, J] := A.Data[I, J] + B.Data[I, J];
  Result := SumMatrix;
end;

class function TMatrix.Multiply(const A, B: TMatrix): TMatrix; static;
var
  ProductMatrix: TMatrix;
  I, J, K: Integer;
begin
  if (Length(A.Data) <> Length(B.Data)) or (Length(A.Data[0]) <> Length(B.Data[0])) then
    raise TMatrixException.Create('Matrix size mismatch');
  ProductMatrix.Data := A.Data;
  for I := 0 to 1 do
    for J := 0 to 1 do
    begin
      ProductMatrix.Data[I, J] := 0;
      for K := 0 to 1 do
        ProductMatrix.Data[I, J] := ProductMatrix.Data[I, J] + A.Data[I, K] * B.Data[K, J];
    end;
  Result := ProductMatrix;
end;

var
  M1, M2, Sum, Product: TMatrix;
begin
  M1.Data[0, 0] := 1; M1.Data[0, 1] := 2;
  M1.Data[1, 0] := 3; M1.Data[1, 1] := 4;

  M2.Data[0, 0] := 5; M2.Data[0, 1] := 6;
  M2.Data[1, 0] := 7; M2.Data[1, 1] := 8;

  try
    Sum := TMatrix.Add(M1, M2);
    Product := TMatrix.Multiply(M1, M2);

    Writeln('Sum:');
    for var I := 0 to 1 do
    begin
      Writeln(Sum.Data[I, 0]:0:0, ' ', Sum.Data[I, 1]:0:0);
    end;

    Writeln('Product:');
    for var I := 0 to 1 do
    begin
      Writeln(Product.Data[I, 0]:0:0, ' ', Product.Data[I, 1]:0:0);
    end;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
