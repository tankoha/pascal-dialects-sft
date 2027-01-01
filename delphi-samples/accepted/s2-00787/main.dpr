program CalculateStats;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TStats = record
    Mean, StdDev: Double;
  end;

var
  Values: array of Double;
  Count: Integer;
  Sum, SumSq: Double;
  Stats: TStats;
begin
  SetLength(Values, 4);
  Values[0] := 2.5;
  Values[1] := 4.0;
  Values[2] := 5.0;
  Values[3] := 3.0;

  Count := Length(Values);
  Sum := 0.0;
  SumSq := 0.0;

  for var I := 0 to Count - 1 do
  begin
    Sum := Sum + Values[I];
    SumSq := SumSq + Values[I] * Values[I];
  end;

  if Count > 0 then
  begin
    Stats.Mean := Sum / Count;
    Stats.StdDev := Sqrt((SumSq - Sum * Sum / Count) / Count);
    Writeln(Format('Mean: %.2f', [Stats.Mean]));
    Writeln(Format('StdDev: %.2f', [Stats.StdDev]));
  end;
end.
