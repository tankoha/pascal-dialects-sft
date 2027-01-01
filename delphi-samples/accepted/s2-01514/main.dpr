program StateMachineDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TState = (stInitial, stRunning, stPaused, stStopped);

  TStateMachine = class
  private
    FCurrentState: TState;
  public
    constructor Create;
    procedure Transition(NextState: TState);
    procedure PrintState;
    procedure Reset;
    property CurrentState: TState read FCurrentState write FCurrentState;
  end;

constructor TStateMachine.Create;
begin
  FCurrentState := stInitial;
end;

procedure TStateMachine.Transition(NextState: TState);
begin
  FCurrentState := NextState;
end;

procedure TStateMachine.PrintState;
begin
  case FCurrentState of
    stInitial: WriteLn('State: Initial');
    stRunning: WriteLn('State: Running');
    stPaused: WriteLn('State: Paused');
    stStopped: WriteLn('State: Stopped');
  end;
end;

procedure TStateMachine.Reset;
begin
  FCurrentState := stInitial;
end;

var
  sm: TStateMachine;
begin
  sm := TStateMachine.Create;
  try
    sm.PrintState;
    sm.Transition(stRunning);
    sm.PrintState;
    sm.Transition(stPaused);
    sm.PrintState;
    sm.Transition(stStopped);
    sm.PrintState;
    sm.Reset;
    sm.PrintState;
  finally
    sm.Free;
  end;
end.
