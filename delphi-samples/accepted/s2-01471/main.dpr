program TrafficLightSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TLightState = (Red, Green, Yellow);

  TrafficLight = record
  private
    FState: TLightState;
  public
    procedure Change;
    function GetState: TLightState;
  end;

procedure TrafficLight.Change;
begin
  case FState of
    Red: FState := Green;
    Green: FState := Yellow;
    Yellow: FState := Red;
  end;
end;

function TrafficLight.GetState: TLightState;
begin
  Result := FState;
end;

var
  T: TrafficLight;
  S: TLightState;
begin
  T.FState := Red;
  for var i := 1 to 3 do
  begin
    T.Change;
    S := T.GetState;
    case S of
      Red: WriteLn('Red');
      Green: WriteLn('Green');
      Yellow: WriteLn('Yellow');
    end;
  end;
end.
