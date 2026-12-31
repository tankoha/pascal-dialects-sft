program FloatingPointStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Numbers = class
  private
    FValues: array[0..9] of Double;
  public
    constructor Create;
    function GetValues: array of Double;
  end;

  Stats = class(Numbers)
  public
    function CalculateMean: Double;
    function CalculateStdDev: Double;
  end;

{ Numbers }

constructor Numbers.Create;
begin
  FValues[0] := 1.5; FValues[1] := 2.3; FValues[2] := 0.7;
  FValues[3] := 4.1; FValues[4] := 3.9; FValues[5] := 1.2;
  FValues[6] := 5.8; FValues[7] := 2.6; FValues[8] := 3.4;
  FValues[9] := 1.1;
end;

function Numbers.GetValues: array of Double;
var
  Values: array of Double;
begin
  SetLength(Values, 10);
  for var i := 0 to 9 do
    Values[i] := FValues[i];
  Result := Values;
end;

{ Stats }

function Stats.CalculateMean: Double;
var
  Sum: Double;
begin
  Sum := 0;
  for var V in GetValues do
    Sum := Sum + V;
  Result := Sum / 10;
end;

function Stats.CalculateStdDev: Double;
var
  Mean, Sum: Double;
begin
  Mean := CalculateMean;
  Sum := 0;
  for var V in GetValues do
    Sum := Sum + (V - Mean) * (V - Mean);
  Result := Sqrt(Sum / 10);
end;

var
  StatsCalc: Stats;
begin
  StatsCalc := Stats.Create;
  try
    Writeln('Mean: ', Format('%2.2f', [StatsCalc.CalculateMean]));
    Writeln('StdDev: ', Format('%2.2f', [StatsCalc.CalculateStdDev]));
  finally
    StatsCalc.Free;
  end;
end.
