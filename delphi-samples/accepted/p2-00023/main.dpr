program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  TAverageCalculator<T> = record
  private
    FItems: TList<T>;
    function SumItems: Double;
  public
    procedure Add(const Value: T);
    function CalculateAverage: Double;
    procedure FreeList;
  end;

procedure TAverageCalculator<T>.Add(const Value: T);
begin
  if FItems = nil then
    FItems := TList<T>.Create;
  FItems.Add(Value);
end;

function TAverageCalculator<T>.SumItems: Double;
var
  Sum: Double;
  i: Integer;
begin
  Sum := 0.0;
  for i := 0 to FItems.Count - 1 do
    Sum := Sum + Double(FItems[i]);
  Result := Sum;
end;

function TAverageCalculator<T>.CalculateAverage: Double;
begin
  if FItems.Count = 0 then
    Result := 0.0
  else
    Result := SumItems / FItems.Count;
end;

procedure TAverageCalculator<T>.FreeList;
begin
  if FItems <> nil then
  begin
    FItems.Free;
    FItems := nil;
  end;
end;

var
  Calculator: TAverageCalculator<Double>;
begin
  Calculator := Default(TAverageCalculator<Double>);
  try
    Calculator.Add(10.5);
    Calculator.Add(20.3);
    Calculator.Add(30.2);

    Writeln(FormatFloat('0.00', Calculator.CalculateAverage));
  finally
    Calculator.FreeList;
  end;
end.
