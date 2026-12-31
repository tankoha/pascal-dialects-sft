program FloatingAverage;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Math;

type
  TNumberProcessor = class
  public
    function Process(const Numbers: array of Double): Double; virtual;
  end;

  TAverageCalculator = class(TNumberProcessor)
  public
    function Process(const Numbers: array of Double): Double; override;
  end;

function TNumberProcessor.Process(const Numbers: array of Double): Double;
begin
  Result := 0.0;
end;

function TAverageCalculator.Process(const Numbers: array of Double): Double;
var
  Sum: Double;
  I: Integer;
begin
  Sum := 0.0;
  for I := 0 to High(Numbers) do
    Sum := Sum + Numbers[I];
  Result := Sum / Length(Numbers);
end;

var
  Calculator: TAverageCalculator;
  Numbers: array of Double;
  Avg: Double;
begin
  Numbers := [1.5, 2.5, 3.5, 4.5];
  Calculator := TAverageCalculator.Create;
  try
    Avg := Calculator.Process(Numbers);
    WriteLn('Average: ', Avg:0:2);
  finally
    Calculator.Free;
  end;
end.
