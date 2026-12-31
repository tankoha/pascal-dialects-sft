program FindMaxInSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Types;

type
  THelper = record
    class function FindMax<T>(Values: T): T; static;
  end;

class function THelper.FindMax<T>(Values: T): T; static;
begin
  Result := Low(Values);
  for var Value in Values do
    if Value > Result then
      Result := Value;
end;

var
  MySet: set of 1..100;
begin
  MySet := [1, 5, 3, 9, 2];
  Writeln('Maximum value: ', THelper.FindMax<MySet>(MySet));
end.
