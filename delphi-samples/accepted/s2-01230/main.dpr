program CalculateAverage;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMeasurement = record
    Value: Double;
    Description: string;
  end;

var
  Measurements: TList<TMeasurement>;
  Sum, Avg: Double;
  M: TMeasurement;
begin
  Measurements := TList<TMeasurement>.Create;
  try
    M.Value := 12.5; M.Description := 'Temperature'; Measurements.Add(M);
    M.Value := 15.3; M.Description := 'Humidity'; Measurements.Add(M);
    M.Value := 18.7; M.Description := 'Pressure'; Measurements.Add(M);

    Sum := 0;
    for M in Measurements do
      Sum := Sum + M.Value;

    Avg := Sum / Measurements.Count;
    WriteLn(Format('Average: %.2f', [Avg]));
  finally
    Measurements.Free;
  end;
end.
