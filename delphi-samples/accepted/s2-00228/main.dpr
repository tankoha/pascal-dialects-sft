program SetGreaterThan;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumbers = (One, Two, Three);

var
  MyNumbers: set of TNumbers;
  Count: Integer;
  N: TNumbers;
begin
  MyNumbers := [One, Two, Three];
  Count := 0;
  for N in MyNumbers do
    if N > Two then
      Inc(Count);
  Writeln(Count);
end.
