program MatrixTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix<T> = record
    Data: array of array of T;
    Rows, Cols: Integer;

    procedure Initialize(R, C: Integer; DefaultValue: T);
    procedure Print;
    function Transpose: TMatrix<T>;
  end;

procedure TMatrix<T>.Initialize(R, C: Integer; DefaultValue: T);
var
  i, j: Integer;
begin
  Rows := R;
  Cols := C;
  SetLength(Data, R);
  for i := 0 to R - 1 do
    SetLength(Data[i], C);
  for i := 0 to R - 1 do
    for j := 0 to C - 1 do
      Data[i][j] := DefaultValue;
end;

procedure TMatrix<T>.Print;
var
  i, j: Integer;
begin
  for i := 0 to Rows - 1 do
  begin
    for j := 0 to Cols - 1 do
      Write(Data[i][j]:3);
    Writeln;
  end;
end;

function TMatrix<T>.Transpose: TMatrix<T>;
var
  ResultMatrix: TMatrix<T>;
  i, j: Integer;
begin
  ResultMatrix.Initialize(Cols, Rows, Data[0][0]);
  for i := 0 to Rows - 1 do
    for j := 0 to Cols - 1 do
      ResultMatrix.Data[j][i] := Data[i][j];
  Transpose := ResultMatrix;
end;

var
  Matrix: TMatrix<Integer>;
  Transposed: TMatrix<Integer>;
  i, j: Integer;
  Counter: Integer;
begin
  Matrix.Initialize(3, 3, 0);
  Counter := 1;
  for i := 0 to 2 do
    for j := 0 to 2 do
    begin
      Matrix.Data[i][j] := Counter;
      Inc(Counter);
    end;

  Writeln('Original Matrix:');
  Matrix.Print;

  Transposed := Matrix.Transpose;
  Writeln('Transposed Matrix:');
  Transposed.Print;
end.
