program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix = record
    Rows, Cols: Integer;
    Data: array of array of Integer;
  end;

function CreateMatrix(Rows, Cols: Integer): TMatrix;
var
  i: Integer;
begin
  Result.Rows := Rows;
  Result.Cols := Cols;
  SetLength(Result.Data, Rows);
  for i := 0 to Rows - 1 do
    SetLength(Result.Data[i], Cols);
end;

function Add(A, B: TMatrix): TMatrix;
var
  i, j: Integer;
begin
  if (A.Rows <> B.Rows) or (A.Cols <> B.Cols) then
    raise Exception.Create('Matrices have different dimensions');
  Result := CreateMatrix(A.Rows, A.Cols);
  for i := 0 to A.Rows - 1 do
    for j := 0 to A.Cols - 1 do
      Result.Data[i][j] := A.Data[i][j] + B.Data[i][j];
end;

function Multiply(A, B: TMatrix): TMatrix;
var
  i, j, k: Integer;
begin
  if A.Cols <> B.Rows then
    raise Exception.Create('Matrix dimensions do not match for multiplication');
  Result := CreateMatrix(A.Rows, B.Cols);
  for i := 0 to A.Rows - 1 do
    for j := 0 to B.Cols - 1 do
    begin
      Result.Data[i][j] := 0;
      for k := 0 to A.Cols - 1 do
        Result.Data[i][j] := Result.Data[i][j] + A.Data[i][k] * B.Data[k][j];
    end;
end;

procedure PrintMatrix(const Title: string; M: TMatrix);
var
  i, j: Integer;
begin
  Writeln(Title);
  for i := 0 to M.Rows - 1 do
  begin
    for j := 0 to M.Cols - 1 do
      Write(M.Data[i][j]:4);
    Writeln;
  end;
end;

var
  Matrices: TList<TMatrix>;
  M1, M2, Sum, Product: TMatrix;
  i, j: Integer;
begin
  Matrices := TList<TMatrix>.Create;
  try
    M1 := CreateMatrix(2, 2);
    M1.Data[0][0] := 1; M1.Data[0][1] := 2;
    M1.Data[1][0] := 3; M1.Data[1][1] := 4;

    M2 := CreateMatrix(2, 2);
    M2.Data[0][0] := 5; M2.Data[0][1] := 6;
    M2.Data[1][0] := 7; M2.Data[1][1] := 8;

    Matrices.Add(M1);
    Matrices.Add(M2);

    Sum := Add(M1, M2);
    PrintMatrix('Sum:', Sum);

    Product := Multiply(M1, M2);
    PrintMatrix('Product:', Product);
  finally
    Matrices.Free;
  end;
end.
