program TableSums;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = array of array of Integer;

var
  N: Integer;
  Matrix: TMatrix;
  RowSums: array of Integer;
  ColSums: array of Integer;
  R, C: Integer;
begin
  ReadLn(N);
  SetLength(Matrix, N, N);
  SetLength(RowSums, N);
  SetLength(ColSums, N);

  for R := 0 to N - 1 do
  begin
    for C := 0 to N - 1 do
      Read(Matrix[R][C]);
    ReadLn;
  end;

  for R := 0 to N - 1 do
  begin
    RowSums[R] := 0;
    for C := 0 to N - 1 do
      RowSums[R] := RowSums[R] + Matrix[R][C];
  end;

  for C := 0 to N - 1 do
  begin
    ColSums[C] := 0;
    for R := 0 to N - 1 do
      ColSums[C] := ColSums[C] + Matrix[R][C];
  end;

  for R := 0 to N - 1 do
  begin
    for C := 0 to N - 1 do
      Write(Matrix[R][C]:4);
    WriteLn(' |', RowSums[R]:4);
  end;

  Write('----+------------');
  WriteLn;
  Write('    |');
  for C := 0 to N - 1 do
    Write(ColSums[C]:4);
  WriteLn;
end.
