program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TLightState = (Red, Yellow, Green);

var
  currentState: TLightState = Red;
begin
  for var i := 0 to 2 do
  begin
    case currentState of
      Red:
        begin
          Writeln('Current state: Red');
          currentState := Yellow;
        end;
      Yellow:
        begin
          Writeln('Current state: Yellow');
          currentState := Green;
        end;
      Green:
        begin
          Writeln('Current state: Green');
          currentState := Red;
        end;
    end;
  end;
end.
