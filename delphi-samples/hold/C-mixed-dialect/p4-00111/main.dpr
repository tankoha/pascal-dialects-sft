program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  IAverageCalculator = interface
    function CalculateAverage(const Values: array of Double): Double;
  end;

  TAverageCalculator = class(TInterfacedObject, IAverageCalculator)
  public
    function CalculateAverage(const Values: array of Double): Double;
  end;

{ TAverageCalculator }

function TAverageCalculator.CalculateAverage(const Values: array of Double): Double;
var
  Sum: Double;
  CalcSum: block(const A: array of Double): Double;
begin
  CalcSum := block(const A: array of Double): Double
  var
    Total: Double;
  begin
    Total := 0;
    for var i := 0 to High(A) do
      Total := Total + A[i];
    result := Total;
  end;
  Sum := CalcSum(Values);
  Result := Sum / Length(Values);
end;

var
  Calculator: IAverageCalculator;
  Numbers: array of Double;
  Average: Double;
begin
  Numbers := [10.5, 20.25, 30.75, 40.0];
  Calculator := TAverageCalculator.Create;
  try
    Average := Calculator.CalculateAverage(Numbers);
    WriteLn(Format('%0.2f', [Average]));
  finally
    Calculator := nil;
  end;
end.
