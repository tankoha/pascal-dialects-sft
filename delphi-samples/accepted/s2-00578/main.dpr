program TrafficLight;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TTrafficLightState = (Red, Yellow, Green);
  TTrafficLight = class
    State: TTrafficLightState;
    procedure ChangeState;
    procedure PrintState;
  end;

  TTrafficLightController = class
    Light: TTrafficLight;
    procedure Run;
  end;

procedure TTrafficLight.ChangeState;
begin
  case State of
    Red: State := Green;
    Green: State := Yellow;
    Yellow: State := Red;
  end;
end;

procedure TTrafficLight.PrintState;
begin
  case State of
    Red: WriteLn('Red');
    Yellow: WriteLn('Yellow');
    Green: WriteLn('Green');
  end;
end;

procedure TTrafficLightController.Run;
begin
  for var I := 0 to 7 do
  begin
    Light.ChangeState;
    Light.PrintState;
  end;
end;

var
  Controller: TTrafficLightController;
begin
  Controller := TTrafficLightController.Create;
  try
    Controller.Light := TTrafficLight.Create;
    Controller.Run;
  finally
    Controller.Light.Free;
    Controller.Free;
  end;
end.
