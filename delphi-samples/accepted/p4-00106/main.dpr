program TemperatureConversion;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IConvertible = interface
  ['{7302B57F-4A9C-49E9-83B9-60715683E443}']
    function ConvertToString: string;
  end;

  TemperatureException = class(Exception);
  Temperature = class(TInterfacedObject, IConvertible)
  private
    FCelsius: Double;
  public
    constructor Create(Celsius: Double);
    function ConvertToString: string;
  end;

{ Temperature }

constructor Temperature.Create(Celsius: Double);
begin
  if Celsius < -273.15 then
    raise TemperatureException.CreateFmt('Temperature below absolute zero: %.2f', [Celsius]);
  FCelsius := Celsius;
end;

function Temperature.ConvertToString: string;
begin
  Result := Format('%.2f°C', [FCelsius]);
end;

var
  T1: IConvertible;
  T2: IConvertible;
begin
  try
    T1 := Temperature.Create(25.5);
    Writeln('Valid temperature: ', T1.ConvertToString);

    T2 := Temperature.Create(-300);
    Writeln('Valid temperature: ', T2.ConvertToString);
  except
    on E: TemperatureException do
      Writeln('Error: ', E.Message);
  end;
end.
