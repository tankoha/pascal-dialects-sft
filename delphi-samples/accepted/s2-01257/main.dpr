program MatrixRowSum;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Rows, Cols: Integer;
  Data: array of array of Integer;
  Sum: Integer;
  i, j: Integer;
begin
  Rows := 3; Cols := 4;
  SetLength(Data, Rows, Cols);

  Data[0, 0] := 1; Data[0, 1] := 2; Data[0, 2] := 3; Data[0, 3] := 4;
  Data[1, 0] := 5; Data[1, 1] := 6; Data[1, 2] := 7; Data[1, 3] := 8;
  Data[2, 0] := 9; Data[2, 1] := 10; Data[2, 2] := 11; Data[2, 3] := 12;

  for i := 0 to Rows - 1 do
  begin
    Sum := 0;
    for j := 0 to Cols - 1 do
      Sum += Data[i, j];
    WriteLn('Row ', i + 1, ': ', Sum);
  end;
end.
