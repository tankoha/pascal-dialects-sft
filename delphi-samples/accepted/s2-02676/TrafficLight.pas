unit TrafficLight;

interface

uses
  System.SysUtils;

type
  TLightState = (lsRed, lsGreen, lsYellow);

  TTrafficLight = record
  private
    FState: TLightState;
  public
    constructor Create(InitialState: TLightState);
    procedure ChangeState(NewState: TLightState);
    function GetState: TLightState;
    procedure PrintState;
  end;

implementation

constructor TTrafficLight.Create(InitialState: TLightState);
begin
  FState := InitialState;
end;

procedure TTrafficLight.ChangeState(NewState: TLightState);
begin
  FState := NewState;
end;

function TTrafficLight.GetState: TLightState;
begin
  Result := FState;
end;

procedure TTrafficLight.PrintState;
begin
  case FState of
    lsRed: Writeln('Red');
    lsGreen: Writeln('Green');
    lsYellow: Writeln('Yellow');
  end;
end;

end.
