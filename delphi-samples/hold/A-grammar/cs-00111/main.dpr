program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Defaults;

type
  ICalculator = interface
    function CalculateAverage(const Values: TArray<Double>): Double;
  end;

  TCalculatorImpl = class(TInterfacedObject, ICalculator)
  public
    function CalculateAverage(const Values: TArray<Double>): Double;
  end;

var
  Calc: ICalculator;
  Numbers: TArray<Double>;
  Avg: Double;
begin
  Numbers := [1.5, 2.5, 3.5, 4.5];
  Calc := TCalculatorImpl.Create;
  try
    Avg := Calc.CalculateAverage(Numbers);
    Writeln(Format('%.2f', [Avg]));
  finally
    Calc := nil;
  end;
end.

{ TCalculatorImpl }

function TCalculatorImpl.CalculateAverage(const Values: TArray<Double>): Double;
begin
  if Length(Values) = 0 then
    Result := 0
  else
    Result := Sum(Values) / Length(Values);
end;
