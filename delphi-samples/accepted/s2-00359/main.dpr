program TestSorter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, SorterUnit;

var
  Sorter: TSorter<Integer>;
  Data: array[0..4] of Integer;
  I: Integer;
begin
  Data := [5, 2, 9, 1, 5];
  Sorter.Sort(Data, 5);
  Write(Data[0]);
  for I := 1 to 4 do
    Write(' ', Data[I]);
  Writeln;
end.
