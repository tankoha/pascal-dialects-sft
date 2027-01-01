program AverageCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TDataPoint = record
    LabelText: string;
    Values: array of Double;
  end;

var
  DataPoints: TList<TDataPoint>;
  DP: TDataPoint;
  Sum: Double;
  Avg: Double;
begin
  DataPoints := TList<TDataPoint>.Create;
  try
    // Sample data
    DP.LabelText := 'A'; DP.Values := [1.1, 2.2, 3.3]; DataPoints.Add(DP);
    DP.LabelText := 'B'; DP.Values := [4.4, 5.5]; DataPoints.Add(DP);
    DP.LabelText := 'C'; DP.Values := [6.6]; DataPoints.Add(DP);

    for var DP in DataPoints do
    begin
      Sum := 0;
      for var V in DP.Values do
        Sum := Sum + V;
      Avg := Sum / Length(DP.Values);
      Writeln(Format('%0.2f', [Avg]));
    end;
  finally
    DataPoints.Free;
  end;
end.
