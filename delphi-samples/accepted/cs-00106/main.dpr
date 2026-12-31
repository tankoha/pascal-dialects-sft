program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  ICalculator = interface
    function CalculateAverage(const Numbers: TList<Double>): Double;
  end;

  AverageCalculator = class(TInterfacedObject, ICalculator)
  public
    function CalculateAverage(const Numbers: TList<Double>): Double;
  end;

{ AverageCalculator }

function AverageCalculator.CalculateAverage(const Numbers: TList<Double>): Double;
var
  Sum: Double;
  I: Integer;
begin
  if Numbers.Count = 0 then
    raise Exception.Create('No numbers provided');
  Sum := 0;
  for I := 0 to Numbers.Count - 1 do
    Sum := Sum + Numbers[I];
  Result := Sum / Numbers.Count;
end;

var
  Numbers: TList<Double>;
  Calculator: ICalculator;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(1.5);
    Numbers.Add(2.5);
    Numbers.Add(3.5);

    Calculator := AverageCalculator.Create;
    try
      Writeln('Average: ', Calculator.CalculateAverage(Numbers):0:2);
    except
      on E: Exception do
        Writeln(E.Message);
    end;
  finally
    Numbers.Free;
  end;
end.
