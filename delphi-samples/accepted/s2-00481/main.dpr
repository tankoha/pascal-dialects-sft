program AverageCalculatorProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  AverageCalculator = class
  private
    FNumbers: TList<Double>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddNumber(Value: Double);
    function CalculateAverage: Double;
  end;

{ AverageCalculator }

constructor AverageCalculator.Create;
begin
  FNumbers := TList<Double>.Create;
end;

destructor AverageCalculator.Destroy;
begin
  FNumbers.Free;
  inherited;
end;

procedure AverageCalculator.AddNumber(Value: Double);
begin
  FNumbers.Add(Value);
end;

function AverageCalculator.CalculateAverage: Double;
var
  Sum: Double;
begin
  Sum := 0.0;
  for var i := 0 to FNumbers.Count - 1 do
    Sum := Sum + FNumbers[i];
  Result := Sum / FNumbers.Count;
end;

var
  Calculator: AverageCalculator;
  Avg: Double;
begin
  Calculator := AverageCalculator.Create;
  try
    Calculator.AddNumber(1.5);
    Calculator.AddNumber(2.5);
    Calculator.AddNumber(3.5);
    Avg := Calculator.CalculateAverage;
    WriteLn('Average: ', Format('%0.2f', [Avg]));
  finally
    Calculator.Free;
  end;
end.
