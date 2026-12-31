program TempConverter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TemperatureUtils;

var
  C1, C2, C3: Double;
  AvgC, AvgF: Double;
begin
  C1 := 20.0;
  C2 := 25.0;
  C3 := 30.0;
  AvgC := AverageTemp([C1, C2, C3]);
  AvgF := ToFahrenheit(AvgC);
  WriteLn(Format('Average in Fahrenheit: %.1f', [AvgF]));
end.
