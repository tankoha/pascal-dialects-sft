program FloatingAverage;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  EInvalidOperation = class(Exception);
  TAverageCalculator<T> = class
  public
    class function Average(const Values: array of T): Double; static;
  end;

{ TAverageCalculator<T> }

class function TAverageCalculator<T>.Average(const Values: array of T): Double;
var
  Sum: Double;
  i: Integer;
begin
  if Length(Values) = 0 then
    raise EInvalidOperation.Create('Array is empty');
  Sum := 0;
  for i := 0 to High(Values) do
    Sum := Sum + Double(Values[i]);
  Result := Sum / Length(Values);
end;

var
  Calculator: TAverageCalculator<Double>;
  Values: array[0..4] of Double;
begin
  Values[0] := 1.5;
  Values[1] := 2.5;
  Values[2] := 3.5;
  Values[3] := 4.5;
  Values[4] := 5.5;

  Calculator := TAverageCalculator<Double>.Create;
  try
    try
      Writeln('Average: ', Calculator.Average(Values):0:2);
    except
      on E: EInvalidOperation do
        Writeln('Error: ', E.Message);
    end;
  finally
    Calculator.Free;
  end;
end.
