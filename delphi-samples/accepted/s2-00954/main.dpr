program MatrixProduct;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = record
    Data: array of array of Integer;
  end;

var
  A, B, C: TMatrix;
  i, j, k: Integer;
begin
  // Initialize matrix A
  SetLength(A.Data, 2);
  SetLength(A.Data[0], 2);
  A.Data[0][0] := 1; A.Data[0][1] := 2;
  SetLength(A.Data[1], 2);
  A.Data[1][0] := 3; A.Data[1][1] := 4;

  // Initialize matrix B
  SetLength(B.Data, 2);
  SetLength(B.Data[0], 2);
  B.Data[0][0] := 5; B.Data[0][1] := 6;
  SetLength(B.Data[1], 2);
  B.Data[1][0] := 7; B.Data[1][1] := 8;

  // Print matrix A
  Writeln('Matrix A:');
  for i := 0 to 1 do
  begin
    for j := 0 to 1 do
      Write(A.Data[i][j]:4);
    Writeln;
  end;

  // Print matrix B
  Writeln('Matrix B:');
  for i := 0 to 1 do
  begin
    for j := 0 to 1 do
      Write(B.Data[i][j]:4);
    Writeln;
  end;

  // Initialize matrix C
  SetLength(C.Data, 2);
  SetLength(C.Data[0], 2);
  SetLength(C.Data[1], 2);

  // Calculate product C = A * B
  for i := 0 to 1 do
    for j := 0 to 1 do
    begin
      C.Data[i][j] := 0;
      for k := 0 to 1 do
        C.Data[i][j] := C.Data[i][j] + A.Data[i][k] * B.Data[k][j];
    end;

  // Print matrix C
  Writeln('Matrix C (A * B):');
  for i := 0 to 1 do
  begin
    for j := 0 to 1 do
      Write(C.Data[i][j]:4);
    Writeln;
  end;
end.
