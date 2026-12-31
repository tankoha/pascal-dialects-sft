program TemperatureConverterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TemperatureConverter = class
  public
    class function CalculateAverageFahrenheit(celsiusValues: TList<Double>): Double;
  end;

{ TemperatureConverter }

class function TemperatureConverter.CalculateAverageFahrenheit(celsiusValues: TList<Double>): Double;
var
  sum: Double;
  i: Integer;
begin
  sum := 0.0;
  for i := 0 to celsiusValues.Count - 1 do
    sum := sum + celsiusValues[i];
  Result := (sum / celsiusValues.Count) * 1.8 + 32.0;
end;

var
  converter: TemperatureConverter;
  temperatures: TList<Double>;
  i: Integer;
begin
  temperatures := TList<Double>.Create;
  try
    temperatures.Add(20.5);
    temperatures.Add(22.3);
    temperatures.Add(19.8);

    converter := TemperatureConverter.Create;
    try
      Writeln(Format('%.2f', [TemperatureConverter.CalculateAverageFahrenheit(temperatures)]));
    finally
      converter.Free;
    end;
  finally
    temperatures.Free;
  end;
end.
