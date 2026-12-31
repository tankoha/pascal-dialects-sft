program TrafficLightTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TrafficLight;

var
  Light: TTrafficLight;
begin
  Light := TTrafficLight.Create;
  try
    for var i := 1 to 5 do
    begin
      Light.Advance;
      case Light.State of
        Red: Writeln('Red');
        Green: Writeln('Green');
        Yellow: Writeln('Yellow');
      end;
    end;
  finally
    Light.Free;
  end;
end.
