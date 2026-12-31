unit TrafficLight;

interface

uses
  System.SysUtils;

type
  TLightState = (Red, Yellow, Green);

  TTrafficLight = class
  private
    FState: TLightState;
  public
    constructor Create;
    procedure Advance;
    property State: TLightState read FState;
  end;

implementation

{ TTrafficLight }

constructor TTrafficLight.Create;
begin
  FState := Red;
end;

procedure TTrafficLight.Advance;
begin
  case FState of
    Red: FState := Green;
    Green: FState := Yellow;
    Yellow: FState := Red;
  end;
end;

end.
