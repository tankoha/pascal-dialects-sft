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
begin
  if Numbers.Count = 0 then
    raise Exception.Create('No numbers provided');
  Result := Numbers.Sum / Numbers.Count;
end;

var
  Numbers: TList<Double>;
  S: string;
  Calculator: ICalculator;
begin
  Numbers := TList<Double>.Create;
  try
    WriteLn('Enter numbers (empty line to finish):');
    while True do
    begin
      ReadLn(S);
      if S = '' then Break;
      try
        Numbers.Add(StrToFloat(S));
      except
        on E: Exception do
          Writeln('Invalid number: ', S);
      end;
    end;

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
