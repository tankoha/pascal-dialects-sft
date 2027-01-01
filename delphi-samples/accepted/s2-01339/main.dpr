program TestBitCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BitCounter;

var
  tests: array[0..3] of Integer = (0, 1, 5, 255);
  i: Integer;
begin
  for i := 0 to High(tests) do
    Writeln('CountBits(', tests[i], ') = ', TBitCounter.CountBits(tests[i]));
end.
