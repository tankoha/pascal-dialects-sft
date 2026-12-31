program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TTrafficLightState = (Red, Yellow, Green);

  EInvalidTransition = class(Exception);

  TTrafficLight = class
  private
    FState: TTrafficLightState;
    procedure SetState(const Value: TTrafficLightState);
  public
    constructor Create;
    destructor Destroy; override;
    procedure TransitionTo(const NewState: TTrafficLightState);
    function CurrentState: TTrafficLightState;
  end;

constructor TTrafficLight.Create;
begin
  FState := Red;
end;

destructor TTrafficLight.Destroy;
begin

end;

procedure TTrafficLight.SetState(const Value: TTrafficLightState);
begin
  FState := Value;
  Writeln('Current state: ', GetEnumName(TypeInfo(TTrafficLightState), Ord(FState)));
end;

procedure TTrafficLight.TransitionTo(const NewState: TTrafficLightState);
begin
  case FState of
    Red:
      begin
        if NewState = Yellow then
          SetState(NewState)
        else if NewState = Green then
          raise EInvalidTransition.Create('Cannot transition from Red to Green')
      end;
    Yellow:
      begin
        if NewState = Green then
          SetState(NewState)
        else if NewState = Red then
          SetState(NewState)
      end;
    Green:
      begin
        if NewState = Yellow then
          SetState(NewState)
        else if NewState = Red then
          raise EInvalidTransition.Create('Cannot transition from Green to Red')
      end;
  end;
end;

function TTrafficLight.CurrentState: TTrafficLightState;
begin
  Result := FState;
end;

var
  Light: TTrafficLight;
begin
  Light := TTrafficLight.Create;
  try
    try
      Light.TransitionTo(Yellow);
      Light.TransitionTo(Green);
      Light.TransitionTo(Yellow);
      Light.TransitionTo(Red);
      Light.TransitionTo(Green); // Should raise an exception
    except
      on E: EInvalidTransition do
        Writeln('Exception: ', E.Message);
    end;
  finally
    Light.Free;
  end;
end.
