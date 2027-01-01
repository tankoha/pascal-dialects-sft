program AverageTemperature;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  count: Integer;
  temps: TList<Double>;
  temp: Double;
  sum: Double;
  i: Integer;
begin
  ReadLn(count);
  temps := TList<Double>.Create;
  try
    for i := 0 to count - 1 do
    begin
      Read(temp);
      temps.Add(temp);
    end;
    sum := 0;
    for temp in temps do
      sum := sum + temp;
    WriteLn(Format('%.1f', [sum / count]));
  finally
    temps.Free;
  end;
end.
