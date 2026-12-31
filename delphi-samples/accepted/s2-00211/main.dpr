program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.TypInfo;

type
  TLightState = (Red, Yellow, Green);

var
  StartTime: TDateTime;
  ElapsedSeconds: Integer;
  CurrentState: TLightState;
begin
  StartTime := Now;
  CurrentState := Red;

  while MillisecondsBetween(Now, StartTime) < 10000 do
  begin
    WriteLn(GetEnumName(TypeInfo(TLightState), Ord(CurrentState)));
    Sleep(1000);

    case CurrentState of
      Red: CurrentState := Green;
      Green: CurrentState := Yellow;
      Yellow: CurrentState := Red;
    end;
  end;
end.
