program TrafficLight;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ITrafficLightState = interface
  ['{C4DCAF1D-9876-42F0-8E21-123456789ABC}']
    function Transition: ITrafficLightState;
  end;

  TRedState = class(TInterfacedObject, ITrafficLightState)
  public
    function Transition: ITrafficLightState;
  end;

  TYellowState = class(TInterfacedObject, ITrafficLightState)
  public
    function Transition: ITrafficLightState;
  end;

  TGreenState = class(TInterfacedObject, ITrafficLightState)
  public
    function Transition: ITrafficLightState;
  end;

  TTrafficLight = class
  private
    FState: ITrafficLightState;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Cycle;
    function CurrentStateName: string;
  end;

{ TRedState }

function TRedState.Transition: ITrafficLightState;
begin
  Result := TYellowState.Create;
end;

{ TYellowState }

function TYellowState.Transition: ITrafficLightState;
begin
  Result := TGreenState.Create;
end;

{ TGreenState }

function TGreenState.Transition: ITrafficLightState;
begin
  Result := TRedState.Create;
end;

{ TTrafficLight }

constructor TTrafficLight.Create;
begin
  FState := TRedState.Create;
end;

destructor TTrafficLight.Destroy;
begin
  FState := nil;
  inherited;
end;

procedure TTrafficLight.Cycle;
begin
  FState := FState.Transition;
end;

function TTrafficLight.CurrentStateName: string;
begin
  if FState is TRedState then
    Result := 'Red'
  else if FState is TYellowState then
    Result := 'Yellow'
  else if FState is TGreenState then
    Result := 'Green'
  else
    Result := 'Unknown';
end;

var
  Light: TTrafficLight;
begin
  Light := TTrafficLight.Create;
  try
    Writeln(Light.CurrentStateName); // Red
    Light.Cycle;
    Writeln(Light.CurrentStateName); // Yellow
    Light.Cycle;
    Writeln(Light.CurrentStateName); // Green
    Light.Cycle;
    Writeln(Light.CurrentStateName); // Red
    Light.Cycle;
    Writeln(Light.CurrentStateName); // Yellow
    Light.Cycle;
    Writeln(Light.CurrentStateName); // Green
  finally
    Light.Free;
  end;
end.
