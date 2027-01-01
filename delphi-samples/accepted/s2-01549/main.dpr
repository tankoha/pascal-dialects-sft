program AverageCalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  AverageCalculator = class
  public
    function CalculateAverage(numbers: TList<Double>): Double;
  end;

{ AverageCalculator }

function AverageCalculator.CalculateAverage(numbers: TList<Double>): Double;
var
  sum: Double;
  i: Integer;
begin
  sum := 0.0;
  for i := 0 to numbers.Count - 1 do
    sum := sum + numbers[i];
  Result := sum / numbers.Count;
end;

var
  calculator: AverageCalculator;
  numbers: TList<Double>;
  i: Integer;
begin
  calculator := AverageCalculator.Create;
  try
    numbers := TList<Double>.Create;
    try
      numbers.Add(10.5);
      numbers.Add(20.3);
      numbers.Add(30.1);
      numbers.Add(40.7);

      Writeln('Average: ', Format('%.2f', [calculator.CalculateAverage(numbers)]));
    finally
      numbers.Free;
    end;
  finally
    calculator.Free;
  end;
end.
