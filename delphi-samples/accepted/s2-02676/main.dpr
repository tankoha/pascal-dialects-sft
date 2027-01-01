program TestTrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TrafficLight;

var
  TL: TTrafficLight;
begin
  TL := TTrafficLight.Create(lsRed);
  try
    TL.PrintState;
    TL.ChangeState(lsGreen);
    TL.PrintState;
    TL.ChangeState(lsYellow);
    TL.PrintState;
    TL.ChangeState(lsRed);
    TL.PrintState;
  finally
    // Records do not need explicit freeing
  end;
end.
