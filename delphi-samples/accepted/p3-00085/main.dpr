program AverageCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Statistics = class
  private
    FValues: TList<Double>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Double);
    function Average: Double;
  end;

{ Statistics }

constructor Statistics.Create;
begin
  FValues := TList<Double>.Create;
end;

destructor Statistics.Destroy;
begin
  FValues.Free;
  inherited;
end;

procedure Statistics.Add(Value: Double);
begin
  FValues.Add(Value);
end;

function Statistics.Average: Double;
var
  Sum: Double;
  I: Integer;
begin
  Sum := 0;
  for I := 0 to FValues.Count - 1 do
    Sum := Sum + FValues[I];
  Result := Sum / FValues.Count;
end;

var
  Stats: Statistics;
begin
  Stats := Statistics.Create;
  try
    Stats.Add(10.5);
    Stats.Add(20.3);
    Stats.Add(30.7);
    WriteLn('Average: ', Format('%.2f', [Stats.Average]));
  finally
    Stats.Free;
  end;
end.
