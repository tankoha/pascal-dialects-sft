program TrafficLightTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TrafficLightUnit;

var
  light: TrafficLight;
  stateNames: array[TLightState] of string = ('Red', 'Yellow', 'Green');
begin
  light := TrafficLight.Create;
  try
    for var i := 1 to 4 do
    begin
      light.Next;
      Writeln(stateNames[light.State]);
    end;
  finally
    light.Free;
  end;
end.
