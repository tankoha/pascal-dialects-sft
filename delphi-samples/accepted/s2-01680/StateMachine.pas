unit StateMachine;

interface

uses
  System.SysUtils, System.TypInfo;

type
  TState = (Idle, Running, Paused, Stopped);

  TStateMachine = class
  private
    FState: TState;
  public
    constructor Create;
    procedure Start;
    procedure Pause;
    procedure Resume;
    procedure Stop;
    function GetState: TState;
    class function Transition<T>(CurrentState: TState; Condition: T): TState; static;
  end;

implementation

{ TStateMachine }

constructor TStateMachine.Create;
begin
  FState := Idle;
end;

procedure TStateMachine.Start;
begin
  FState := Running;
end;

procedure TStateMachine.Pause;
begin
  if FState = Running then
    FState := Paused;
end;

procedure TStateMachine.Resume;
begin
  if FState = Paused then
    FState := Running;
end;

procedure TStateMachine.Stop;
begin
  FState := Stopped;
end;

function TStateMachine.GetState: TState;
begin
  Result := FState;
end;

class function TStateMachine.Transition<T>(CurrentState: TState; Condition: T): TState;
begin
  Result := CurrentState;
  if CurrentState = Running then
    Result := Paused
  else if CurrentState = Paused then
    Result := Running;
end;

end.
