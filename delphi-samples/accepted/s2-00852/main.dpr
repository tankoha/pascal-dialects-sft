program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TLightState = (Red, Green, Yellow);

var
  State: TLightState;
  Cycle: Integer;
begin
  for Cycle := 1 to 3 do
  begin
    State := Red;
    Writeln('Red');

    State := Green;
    Writeln('Green');

    State := Yellow;
    Writeln('Yellow');
  end;
end.
