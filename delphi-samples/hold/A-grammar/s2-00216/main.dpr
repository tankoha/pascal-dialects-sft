program CountInSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Types;

type
  TMySet = set of 1..10;

  TData = record
    MySet: TMySet;
    class function CountInSet(const Items: array of Integer): Integer; static;
  end;

class function TData.CountInSet(const Items: array of Integer): Integer;
var
  I: Integer;
  Total: Integer;
begin
  Total := 0;
  for I := Low(Items) to High(Items) do
    if Items[I] in MySet then
      Inc(Total);
  Result := Total;
end;

var
  Data: TData;
  Count: Integer;
begin
  Data.MySet := [1, 3, 5, 7, 9];
  Count := TData.CountInSet([1, 2, 3, 4, 5]);
  Writeln('Count: ', Count);
  Count := TData.CountInSet([2, 4, 6, 8, 10]);
  Writeln('Count: ', Count);
end.
