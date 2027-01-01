program FloatingStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TStats<T> = record
    Count: Integer;
    Sum: T;
    Min: T;
    Max: T;
  end;

var
  Stats: TStats<Double>;
  Values: array[1..5] of Double;
  I: Integer;
begin
  Values[1] := 1.0;
  Values[2] := 2.5;
  Values[3] := 3.5;
  Values[4] := 4.5;
  Values[5] := 5.0;

  Stats.Count := 0;
  Stats.Sum := 0.0;
  Stats.Min := MaxDouble;
  Stats.Max := -MaxDouble;

  for I := 1 to 5 do
  begin
    if Stats.Count = 0 then
    begin
      Stats.Min := Values[I];
      Stats.Max := Values[I];
    end
    else
    begin
      if Values[I] < Stats.Min then
        Stats.Min := Values[I];
      if Values[I] > Stats.Max then
        Stats.Max := Values[I];
    end;

    Stats.Count := Stats.Count + 1;
    Stats.Sum := Stats.Sum + Values[I];
  end;

  WriteLn('Count: ', Stats.Count);
  WriteLn('Sum: ', FloatToStrF(Stats.Sum, ffFixed, 10, 2));
  WriteLn('Min: ', FloatToStrF(Stats.Min, ffFixed, 10, 2));
  WriteLn('Max: ', FloatToStrF(Stats.Max, ffFixed, 10, 2));
end.
