program AverageCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumber = class
  private
    FValue: Double;
  public
    constructor Create(AValue: Double);
    function GetValue: Double;
  end;

constructor TNumber.Create(AValue: Double);
begin
  FValue := AValue;
end;

function TNumber.GetValue: Double;
begin
  Result := FValue;
end;

var
  Numbers: TList<TNumber>;
  Number: TNumber;
  Sum: Double;
  Avg: Double;
begin
  Numbers := TList<TNumber>.Create;
  try
    Numbers.Add(TNumber.Create(10.5));
    Numbers.Add(TNumber.Create(20.3));
    Numbers.Add(TNumber.Create(30.2));
    Numbers.Add(TNumber.Create(40.1));

    Sum := 0.0;
    for Number in Numbers do
    begin
      Sum := Sum + Number.GetValue;
      Number.Free;
    end;

    Avg := Sum / Numbers.Count;
    WriteLn('Average: ', Format('%.2f', [Avg]));
  finally
    Numbers.Free;
  end;
end.
