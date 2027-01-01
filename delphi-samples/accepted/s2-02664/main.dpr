program TrafficLightTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo, TrafficLightUnit;

var
  Light: TTrafficLight;
  Cycles: Integer;
begin
  Light.State := Red;
  Cycles := 0;
  while Cycles < 5 do
  begin
    Light.State := TTrafficLight.NextState(Light.State);
    Inc(Cycles);
    Writeln(GetEnumName(TypeInfo(TTrafficLightState), Ord(Light.State)));
  end;
end.
