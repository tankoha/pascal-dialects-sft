program CalculatorTest;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TCalculator = class
  public
    class function ComputeAverage<T>(const Values: array of T): Double;
  end;

  EEmptyArray = class(Exception);

{ TCalculator }

class function TCalculator.ComputeAverage<T>(const Values: array of T): Double;
var
  Sum: Double;
  Count: Integer;
  i: Integer;
begin
  if Length(Values) = 0 then
    raise EEmptyArray.Create('Array is empty');
  Sum := 0;
  Count := Length(Values);
  for i := 0 to Count - 1 do
    Sum := Sum + Double(Values[i]);
  Result := Sum / Count;
end;

var
  Calc: TCalculator;
  Values: array of Double;
  Average: Double;
begin
  Calc := TCalculator.Create;
  try
    Values := [1.5, 2.5, 3.5, 4.5];
    Average := Calc.ComputeAverage<Double>(Values);
    WriteLn('Average: ', FloatToStr(Average));
  except
    on E: EEmptyArray do
      WriteLn('Error: ', E.Message);
  end;
  Calc.Free;
end.
