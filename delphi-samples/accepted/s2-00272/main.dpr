program CalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Calculator = class
    class function CalculateMinMax(Values: array of Integer): string;
  end;

{ Calculator }

class function Calculator.CalculateMinMax(Values: array of Integer): string;
var
  MinVal, MaxVal: Integer;
  i: Integer;
begin
  MinVal := Values[0];
  MaxVal := Values[0];
  for i := 1 to High(Values) do
  begin
    if Values[i] < MinVal then
      MinVal := Values[i];
    if Values[i] > MaxVal then
      MaxVal := Values[i];
  end;
  Result := Format('Min: %d, Max: %d', [MinVal, MaxVal]);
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
