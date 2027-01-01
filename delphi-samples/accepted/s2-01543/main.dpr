program FloatingPointStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TCalcMode = (cmAverage, cmStdDev);

var
  values: array of Double;
  sum, sqSum: Double;
  count: Integer;
  average, stdDev: Double;
begin
  values := [3.5, 4.2, 5.1];
  sum := 0;
  sqSum := 0;
  count := 0;

  for var i := 0 to High(values) do
  begin
    sum := sum + values[i];
    sqSum := sqSum + values[i] * values[i];
    Inc(count);
  end;

  if count > 0 then
  begin
    average := sum / count;
    stdDev := Sqrt((sqSum / count) - (average * average));

    Writeln('Average: ', Format('%6.2f', [average]));
    Writeln('Standard Deviation: ', Format('%6.2f', [stdDev]));
  end
  else
    Writeln('No valid values entered.');
end.
