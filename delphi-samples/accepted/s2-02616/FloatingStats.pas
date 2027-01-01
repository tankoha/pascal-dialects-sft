unit FloatingStats;

interface

uses
  System.SysUtils, System.Math;

type
  TStats = record
    Sum: Double;
    Average: Double;
    StandardDeviation: Double;
  end;

  TFloatingStats<T> = class
  public
    class function ComputeStats(const Values: array of T): TStats; static;
  end;

implementation

{ TFloatingStats<T> }

class function TFloatingStats<T>.ComputeStats(const Values: array of T): TStats;
var
  Sum: Double;
  SumOfSquares: Double;
  Count: Integer;
  i: Integer;
begin
  Sum := 0.0;
  SumOfSquares := 0.0;
  Count := Length(Values);
  if Count = 0 then
  begin
    Result.Sum := 0.0;
    Result.Average := 0.0;
    Result.StandardDeviation := 0.0;
    Exit;
  end;

  for i := 0 to High(Values) do
  begin
    Sum := Sum + T(Values[i]);
    SumOfSquares := SumOfSquares + T(Values[i]) * T(Values[i]);
  end;

  Result.Sum := Sum;
  Result.Average := Sum / Count;
  Result.StandardDeviation := Sqrt((SumOfSquares - (Sum * Sum) / Count) / (Count - 1));
end;

end.
