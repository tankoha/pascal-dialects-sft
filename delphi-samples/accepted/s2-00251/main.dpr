program AverageTemperature;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  TReading = record
    Day: string;
    Temp: Double;
  end;

var
  Readings: TList<TReading>;
  R: TReading;
  Avg: Double;
  i: Integer;
begin
  Readings := TList<TReading>.Create;
  try
    R.Day := 'Monday'; R.Temp := 72.0; Readings.Add(R);
    R.Day := 'Tuesday'; R.Temp := 68.0; Readings.Add(R);
    R.Day := 'Wednesday'; R.Temp := 70.0; Readings.Add(R);
    R.Day := 'Thursday'; R.Temp := 75.0; Readings.Add(R);
    R.Day := 'Friday'; R.Temp := 69.0; Readings.Add(R);

    Avg := 0.0;
    for i := 0 to Readings.Count - 1 do
      Avg := Avg + Readings[i].Temp;
    Avg := Avg / Readings.Count;

    WriteLn(Format('%.2f', [Avg]));
  finally
    Readings.Free;
  end;
end.
