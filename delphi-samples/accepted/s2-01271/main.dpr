program MatrixTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix<T> = record
    Data: array[0..1, 0..1] of T;
    procedure Transpose(var Target: Matrix<T>);
    procedure Print;
  end;

procedure Matrix<T>.Transpose(var Target: Matrix<T>);
var
  i, j: Integer;
begin
  for i := 0 to 1 do
    for j := 0 to 1 do
      Target.Data[j, i] := Data[i, j];
end;

procedure Matrix<T>.Print;
var
  i, j: Integer;
begin
  for i := 0 to 1 do
  begin
    for j := 0 to 1 do
      Write(Data[i, j]:4);
    Writeln;
  end;
end;

var
  Original, Transposed: Matrix<Integer>;
begin
  Original.Data[0, 0] := 1; Original.Data[0, 1] := 2;
  Original.Data[1, 0] := 3; Original.Data[1, 1] := 4;

  Transposed.Transpose(Original);

  Writeln('Original:');
  Original.Print;
  Writeln('Transposed:');
  Transposed.Print;
end.
