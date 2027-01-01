unit TrafficLightUnit;

interface

uses
  System.SysUtils, System.TypInfo;

type
  TTrafficLightState = (Red, Yellow, Green);

  TTrafficLight = record
    State: TTrafficLightState;
    class function NextState(const Current: TTrafficLightState): TTrafficLightState; static;
  end;

implementation

{ TTrafficLight }

class function TTrafficLight.NextState(const Current: TTrafficLightState): TTrafficLightState;
begin
  case Current of
    Red: Result := Green;
    Yellow: Result := Red;
    Green: Result := Yellow;
  end;
end;

end.
