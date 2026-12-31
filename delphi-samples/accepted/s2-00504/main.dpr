program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TLightState = (Red, Green, Yellow);

  TTrafficLight = class
  private
    FState: TLightState;
  public
    constructor Create;
    procedure Transition;
    function GetState: TLightState;
  end;

constructor TTrafficLight.Create;
begin
  FState := Red;
end;

procedure TTrafficLight.Transition;
begin
  case FState of
    Red: FState := Green;
    Green: FState := Yellow;
    Yellow: FState := Red;
  end;
end;

function TTrafficLight.GetState: TLightState;
begin
  Result := FState;
end;

var
  Light: TTrafficLight;
  i: Integer;
begin
  Light := TTrafficLight.Create;
  try
    for i := 0 to 9 do
    begin
      Light.Transition;
      case Light.GetState of
        Red: Writeln('Red');
        Green: Writeln('Green');
        Yellow: Writeln('Yellow');
      end;
    end;
  finally
    Light.Free;
  end;
end.
