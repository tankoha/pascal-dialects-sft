program AverageOfSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDoubleSet = set of Double;

var
  Numbers: TDoubleSet;
  Sum: Double;
  Avg: Double;
begin
  Numbers := [1.5, 2.7, 3.2, 4.8];
  Sum := 0;
  for var Num in Numbers do
    Sum := Sum + Num;
  Avg := Sum / Length(Numbers);
  Writeln(FormatFloat('0.00', Avg));
end.
