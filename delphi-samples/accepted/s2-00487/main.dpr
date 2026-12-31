program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TLightState = (Red, Yellow, Green);

var
  cycles: Integer;
  state: TLightState;
begin
  for cycles := 1 to 10 do
  begin
    state := Red;
    case state of
      Red: Writeln('Red');
      Yellow: Writeln('Yellow');
      Green: Writeln('Green');
    end;
    state := Yellow;
    case state of
      Red: Writeln('Red');
      Yellow: Writeln('Yellow');
      Green: Writeln('Green');
    end;
    state := Green;
    case state of
      Red: Writeln('Red');
      Yellow: Writeln('Yellow');
      Green: Writeln('Green');
    end;
  end;
end.
