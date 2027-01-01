program TestFloatingStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, FloatingStats;

var
  Stats: TStats;
  Values: array of Double;
begin
  Values := [1.5, 2.5, 3.5, 4.5];
  Stats := TFloatingStats<Double>.ComputeStats(Values);
  WriteLn('Sum: ', Format('%6.2f', [Stats.Sum]));
  WriteLn('Average: ', Format('%6.2f', [Stats.Average]));
  WriteLn('Standard Deviation: ', Format('%6.2f', [Stats.StandardDeviation]));
end.
