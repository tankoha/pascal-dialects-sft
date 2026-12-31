program CalculateStats;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TData = record
    Values: array of Integer;
    Count: Integer;
  end;

  TStats = record
    Average: Double;
    Median: Double;
  end;

function CalculateAverage(const Data: TData): Double;
var
  Sum: Int64;
  i: Integer;
begin
  Sum := 0;
  for i := 0 to Data.Count - 1 do
    Sum := Sum + Data.Values[i];
  Result := Sum / Data.Count;
end;

function CalculateMedian(const Data: TData): Double;
var
  Sorted: array of Integer;
  i, j: Integer;
begin
  SetLength(Sorted, Data.Count);
  for i := 0 to Data.Count - 1 do
    Sorted[i] := Data.Values[i];

  for i := 0 to Data.Count - 2 do
    for j := i + 1 to Data.Count - 1 do
      if Sorted[i] > Sorted[j] then
      begin
        Integer(Sorted[i]) := Sorted[j] + Sorted[i] - Sorted[j];
        Integer(Sorted[j]) := Sorted[i] + Sorted[j] - Sorted[j];
      end;

  if Data.Count mod 2 = 1 then
    Result := Sorted[Data.Count div 2]
  else
    Result := (Sorted[Data.Count div 2 - 1] + Sorted[Data.Count div 2]) / 2;
end;

var
  Data: TData;
  Stats: TStats;
begin
  SetLength(Data.Values, 5);
  Data.Values[0] := 1;
  Data.Values[1] := 2;
  Data.Values[2] := 3;
  Data.Values[3] := 4;
  Data.Values[4] := 5;
  Data.Count := 5;

  Stats.Average := CalculateAverage(Data);
  Stats.Median := CalculateMedian(Data);

  Writeln('Average: ', Format('%.6f', [Stats.Average]));
  Writeln('Median: ', Format('%.6f', [Stats.Median]));
end.
