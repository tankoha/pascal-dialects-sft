program SortDynamicArray;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntList = array of Integer;

procedure SortList(var L: TIntList);
var
  i, j: Integer;
  temp: Integer;
begin
  for i := Low(L) to High(L) - 1 do
    for j := i + 1 to High(L) do
      if L[i] > L[j] then
      begin
        temp := L[i];
        L[i] := L[j];
        L[j] := temp;
      end;
end;

var
  Numbers: TIntList;
  i: Integer;
begin
  Numbers := [5, 2, 9, 1, 5, 6];
  SortList(Numbers);
  for i := Low(Numbers) to High(Numbers) do
    Write(Numbers[i]:4);
  Writeln;
end.
