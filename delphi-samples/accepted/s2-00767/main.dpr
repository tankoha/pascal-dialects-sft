program TextReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStats = record
    Count: Integer;
    Sum: Int64;
    Average: Double;
  end;

  TUtils = class
  public
    class function ComputeAverage<T>(const Values: array of T; Count: Integer): Double;
  end;

{ TUtils }

class function TUtils.ComputeAverage<T>(const Values: array of T; Count: Integer): Double;
var
  Sum: Int64;
  i: Integer;
begin
  Sum := 0;
  for i := Low(Values) to High(Values) do
    Sum := Sum + Integer(Values[i]);
  Result := Sum / Count;
end;

var
  Numbers: array of Integer;
  Stats: TStats;
  i: Integer;
begin
  Numbers := [15, 30, 45];

  Stats.Count := Length(Numbers);
  Stats.Sum := 0;
  for i := 0 to High(Numbers) do
    Stats.Sum := Stats.Sum + Numbers[i];
  Stats.Average := TUtils.ComputeAverage<Integer>(Numbers, Stats.Count);

  Writeln('Report:');
  Writeln('Count: ', Stats.Count);
  Writeln('Sum: ', Stats.Sum);
  Writeln('Average: ', Stats.Average:0:2);
end.
