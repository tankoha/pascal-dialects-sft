program TemperatureChecker;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTemperatureState = (tsValid, tsInvalid);
  TInvalidTemperatureException = class(Exception);

var
  Temp: Integer;
  State: TTemperatureState;
begin
  Temp := 25; // Sample temperature value

  try
    if (Temp < -273) or (Temp > 1000) then
      raise TInvalidTemperatureException.CreateFmt('Temperature %d is outside valid range', [Temp]);

    Writeln('Temperature within valid range');
  except
    on E: TInvalidTemperatureException do
      Writeln(E.Message);
  end;
end.
