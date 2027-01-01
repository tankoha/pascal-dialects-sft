program TrafficLightSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TState = (Red, Yellow, Green);

  TrafficLight = class
  private
    FState: TState;
  public
    constructor Create;
    procedure Next;
    function CurrentState: TState;
    procedure PrintState;
  end;

{ TrafficLight }

constructor TrafficLight.Create;
begin
  FState := Red;
end;

procedure TrafficLight.Next;
begin
  case FState of
    Red: FState := Green;
    Green: FState := Yellow;
    Yellow: FState := Red;
  end;
end;

function TrafficLight.CurrentState: TState;
begin
  Result := FState;
end;

procedure TrafficLight.PrintState;
begin
  case FState of
    Red: Writeln('Red');
    Yellow: Writeln('Yellow');
    Green: Writeln('Green');
  end;
end;

var
  Light: TrafficLight;
begin
  Light := TrafficLight.Create;
  try
    Light.PrintState; // Red
    Light.Next;
    Light.PrintState; // Green
    Light.Next;
    Light.PrintState; // Yellow
    Light.Next;
    Light.PrintState; // Red
  finally
    Light.Free;
  end;
end.
