program AverageOfSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDoubleSet = set of 0..255;

var
  Numbers: TDoubleSet;
  Sum: Double;
  Avg: Double;
begin
  Numbers := [1, 2, 3, 4];
  Sum := 0;
  for var Num in Numbers do
    Sum := Sum + Double(Num);
  Avg := Sum / 4;
  Writeln(FormatFloat('0.00', Avg));
end.
