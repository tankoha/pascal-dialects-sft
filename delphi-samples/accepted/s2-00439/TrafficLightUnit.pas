unit TrafficLightUnit;

interface

type
  TLightState = (Red, Yellow, Green);

  TrafficLight = class
  private
    FState: TLightState;
  public
    property State: TLightState read FState write FState;
    procedure Next;
  end;

implementation

procedure TrafficLight.Next;
begin
  case FState of
    Red: FState := Yellow;
    Yellow: FState := Green;
    Green: FState := Red;
  end;
end;

end.
