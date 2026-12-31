program CalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Linq;

type
  Calculator = class
    class function CalculateMinMax(Values: array of Integer): string;
  end;

{ Calculator }

class function Calculator.CalculateMinMax(Values: array of Integer): string;
begin
  Result := Format('Min: %d, Max: %d', [Values.Min, Values.Max]);
end;

var
  Calc: Calculator;
  Result: string;
begin
  Calc := Calculator.Create;
  try
    Result := Calc.CalculateMinMax([5, 2, 8, 1, 9]);
    Writeln(Result);
  finally
    Calc.Free;
  end;
end.
