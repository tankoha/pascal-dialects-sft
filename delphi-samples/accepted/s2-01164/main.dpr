program TrafficLightSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults, System.TypInfo;

type
  TLightState = (Red, Green, Yellow);

  TrafficLight = class
  private
    FState: TLightState;
  public
    constructor Create;
    class function AdvanceState<T>(const Current: T): T;
    procedure Cycle;
    procedure PrintState;
  end;

{ TrafficLight }

constructor TrafficLight.Create;
begin
  FState := Red;
end;

class function TrafficLight.AdvanceState<T>(const Current: T): T;
var
  NextState: T;
begin
  if TComparer<T>.Default.Compare(Current, Red) = 0 then
    NextState := Green
  else if TComparer<T>.Default.Compare(Current, Green) = 0 then
    NextState := Yellow
  else if TComparer<T>.Default.Compare(Current, Yellow) = 0 then
    NextState := Red;
  Result := NextState;
end;

procedure TrafficLight.Cycle;
begin
  FState := AdvanceState<TLightState>(FState);
end;

procedure TrafficLight.PrintState;
begin
  WriteLn('Current state: ', GetEnumName(TypeInfo(TLightState), Ord(FState)));
end;

var
  Light: TrafficLight;
begin
  Light := TrafficLight.Create;
  try
    for var i := 1 to 5 do
    begin
      Light.Cycle;
      Light.PrintState;
    end;
  finally
    Light.Free;
  end;
end.
