program WeightedAverageDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TMathUtils = class
  public
    class function WeightedAverage<T>(const Values: array of T; const Weights: array of T): Double;
  end;

  EWeightSumZero = class(Exception)
  end;

{ TMathUtils }

class function TMathUtils.WeightedAverage<T>(const Values: array of T; const Weights: array of T): Double;
var
  SumWeights, SumProducts: Double;
  i: Integer;
begin
  SumWeights := 0.0;
  SumProducts := 0.0;
  for i := Low(Values) to High(Values) do
  begin
    SumWeights := SumWeights + Double(Weights[i]);
    SumProducts := SumProducts + Double(Values[i]) * Double(Weights[i]);
  end;
  if SumWeights = 0.0 then
    raise EWeightSumZero.Create('Sum of weights is zero');
  Result := SumProducts / SumWeights;
end;

var
  Values: array[0..2] of Double;
  Weights: array[0..2] of Double;
  Avg: Double;
begin
  Values[0] := 10.0; Values[1] := 20.0; Values[2] := 30.0;
  Weights[0] := 1.0; Weights[1] := 2.0; Weights[2] := 3.0;

  try
    Avg := TMathUtils.WeightedAverage<Double>(Values, Weights);
    Writeln('Weighted average: ', Format('%.2f', [Avg]));
  except
    on E: EWeightSumZero do
      Writeln('Error: ', E.Message);
  end;
end.
