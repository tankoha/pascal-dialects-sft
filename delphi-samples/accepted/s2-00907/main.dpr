program IntSetEnumeration;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntSet = set of 1..10;

var
  S: TIntSet;
begin
  S := [1, 3, 5, 7, 9];
  for var i in S do
    Writeln(i);
end.
