program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAverageCalculator<T> = class
  private
    FValues: TList<T>;
    FToDouble: function(const V: T): Double;
  public
    constructor Create(AToDouble: function(const V: T): Double);
    destructor Destroy; override;
    procedure Add(Value: T);
    function Calculate: Double;
  end;

{ TAverageCalculator<T> }

constructor TAverageCalculator<T>.Create(AToDouble: function(const V: T): Double);
begin
  FValues := TList<T>.Create;
  FToDouble := AToDouble;
end;

destructor TAverageCalculator<T>.Destroy;
begin
  FValues.Free;
  inherited;
end;

procedure TAverageCalculator<T>.Add(Value: T);
begin
  FValues.Add(Value);
end;

function TAverageCalculator<T>.Calculate: Double;
var
  Sum: Double;
  I: Integer;
begin
  Sum := 0;
  for I := 0 to FValues.Count - 1 do
    Sum := Sum + FToDouble(FValues[I]);
  Result := Sum / FValues.Count;
end;

var
  Calculator: TAverageCalculator<Double>;
begin
  Calculator := TAverageCalculator<Double>.Create(function(const V: Double): Double begin Result := V; end);
  try
    Calculator.Add(10.5);
    Calculator.Add(20.75);
    Calculator.Add(30.25);
    Writeln(Format('Average: %.2f', [Calculator.Calculate]));
  finally
    Calculator.Free;
  end;
end.
