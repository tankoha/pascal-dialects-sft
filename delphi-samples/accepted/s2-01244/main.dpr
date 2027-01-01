program TemperatureConverterDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TConverter = reference to function(Value: Double): Double;

  TemperatureConverter = class
  public
    class procedure Convert(Values: TList<Double>; Converter: TConverter);
  end;

{ TemperatureConverter }

class procedure TemperatureConverter.Convert(Values: TList<Double>; Converter: TConverter);
var
  Fahrenheit: Double;
begin
  for var Celsius in Values do
  begin
    Fahrenheit := Converter(Celsius);
    Writeln(Fahrenheit:0:1); // Fixed-point notation with one decimal place
  end;
end;

var
  CelsiusValues: TList<Double>;
begin
  CelsiusValues := TList<Double>.Create;
  try
    CelsiusValues.Add(0.0);
    CelsiusValues.Add(100.0);
    CelsiusValues.Add(37.0);

    TemperatureConverter.Convert(CelsiusValues,
      function(Celsius: Double): Double
      begin
        Result := Celsius * 9.0 / 5.0 + 32.0;
      end);
  finally
    CelsiusValues.Free;
  end;
end.
