program AverageCalculator;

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
    procedure AddNumber(Number: Double);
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

procedure AverageCalculator.AddNumber(Number: Double);
begin
  FNumbers.Add(Number);
end;

function AverageCalculator.CalculateAverage: Double;
var
  Sum: Double;
begin
  Sum := 0;
  for var Number in FNumbers do
    Sum := Sum + Number;
  Result := Sum / FNumbers.Count;
end;

var
  Calculator: AverageCalculator;
begin
  Calculator := AverageCalculator.Create;
  try
    Calculator.AddNumber(10.5);
    Calculator.AddNumber(20.3);
    Calculator.AddNumber(30.7);
    Calculator.AddNumber(40.1);
    Writeln('Average: ', FormatFloat('0.00', Calculator.CalculateAverage));
  finally
    Calculator.Free;
  end;
end.
