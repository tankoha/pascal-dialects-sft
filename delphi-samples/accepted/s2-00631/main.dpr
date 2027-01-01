program LightBulb;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TBulbState = (bsOff, bsOn, bsBlinking);

var
  State: TBulbState;

procedure Toggle;
begin
  case State of
    bsOff: State := bsOn;
    bsOn: State := bsOff;
    bsBlinking: State := bsOn;
  end;
  WriteLn('Toggled: ', GetEnumName(TypeInfo(TBulbState), Ord(State)));
end;

procedure StartBlink;
begin
  if State = bsBlinking then
    Exit;
  State := bsBlinking;
  WriteLn('Blinking started');
end;

procedure StopBlink;
begin
  if State <> bsBlinking then
    Exit;
  State := bsOn;
  WriteLn('Blinking stopped');
end;

begin
  State := bsOff;
  Toggle; // On
  StartBlink; // Blinking
  StopBlink; // On
  Toggle; // Off
  StartBlink; // Blinking
  StopBlink; // On
  Toggle; // Off
end.
