program TrafficLight;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TTrafficLightState = (tlRed, tlYellow, tlGreen);

  TTrafficLight = class
  private
    FState: TTrafficLightState;
    procedure SetState(const NewState: TTrafficLightState);
  public
    constructor Create;
    procedure Next;
    function GetState: TTrafficLightState;
    function GetStateName: string;
  end;

constructor TTrafficLight.Create;
begin
  FState := tlRed;
end;

procedure TTrafficLight.SetState(const NewState: TTrafficLightState);
begin
  FState := NewState;
end;

procedure TTrafficLight.Next;
begin
  case FState of
    tlRed: SetState(tlGreen);
    tlGreen: SetState(tlYellow);
    tlYellow: SetState(tlRed);
  end;
end;

function TTrafficLight.GetState: TTrafficLightState;
begin
  Result := FState;
end;

function TTrafficLight.GetStateName: string;
begin
  case FState of
    tlRed: Result := 'Red';
    tlGreen: Result := 'Green';
    tlYellow: Result := 'Yellow';
  end;
end;

var
  Light: TTrafficLight;
begin
  Light := TTrafficLight.Create;
  try
    Writeln('Initial state: ', Light.GetStateName);
    for var I := 1 to 3 do
    begin
      Light.Next;
      Writeln('State after step ', I, ': ', Light.GetStateName);
    end;
  finally
    Light.Free;
  end;
end.
