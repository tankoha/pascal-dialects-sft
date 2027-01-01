program SumOfArray;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntArray = array of Integer;
  TArrayStats = record
    Values: TIntArray;
    Sum: Integer;
  end;

var
  Stats: TArrayStats;
  I: Integer;
begin
  Stats.Values := [1, 2, 3, 4, 5];
  Stats.Sum := 0;

  for I := Low(Stats.Values) to High(Stats.Values) do
    Stats.Sum := Stats.Sum + Stats.Values[I];

  for I := Low(Stats.Values) to High(Stats.Values) do
    Write(Stats.Values[I], ' ');
  Writeln('Sum: ', Stats.Sum);
end.
