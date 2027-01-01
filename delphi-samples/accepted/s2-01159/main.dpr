program TestSetBitCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, SetBitCounter;

type
  TTestCase = (Zero, One, Two, Three);

var
  TestCases: array of TTestCase = [Zero, One, Two, Three];
  N: Integer;
begin
  for var I := Low(TestCases) to High(TestCases) do
  begin
    N := Ord(TestCases[I]);
    Writeln('Number ', N, ' has ', CountSetBits(N), ' set bit(s)');
  end;
end.
