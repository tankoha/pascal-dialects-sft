program WeightedAverage;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  AverageCalculator = class
  public
    function Calculate: Double; virtual;
  end;

  WeightedAverageCalculator = class(AverageCalculator)
  public
    function Calculate: Double; override;
  end;

{ AverageCalculator }

function AverageCalculator.Calculate: Double;
begin
  Result := 0;
end;

{ WeightedAverageCalculator }

function WeightedAverageCalculator.Calculate: Double;
begin
  Result := (1.5 * 10 + 2.0 * 20 + 0.5 * 30) / (1.5 + 2.0 + 0.5);
end;

var
  calculator: WeightedAverageCalculator;
begin
  calculator := WeightedAverageCalculator.Create;
  try
    var weightedAverage := calculator.Calculate;
    WriteLn(Format('%.2f', [weightedAverage]));
  finally
    calculator.Free;
  end;
end.
