program StateMachineDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TState = (StateA, StateB);
  IStateMachine = interface
    procedure Transition(NewState: TState);
    function CurrentState: TState;
  end;

  EStateTransitionError = class(Exception);

  TStateMachine = class(TInterfacedObject, IStateMachine)
  private
    FCurrentState: TState;
  public
    constructor Create;
    procedure Transition(NewState: TState);
    function CurrentState: TState;
  end;

{ EStateTransitionError }

{ TStateMachine }

constructor TStateMachine.Create;
begin
  FCurrentState := StateA;
end;

procedure TStateMachine.Transition(NewState: TState);
begin
  if (FCurrentState = StateA) and (NewState <> StateB) then
    raise EStateTransitionError.Create('Invalid transition from StateA')
  else if (FCurrentState = StateB) and (NewState <> StateA) then
    raise EStateTransitionError.Create('Invalid transition from StateB')
  else
    FCurrentState := NewState;
end;

function TStateMachine.CurrentState: TState;
begin
  Result := FCurrentState;
end;

var
  SM: IStateMachine;
begin
  SM := TStateMachine.Create;
  try
    Writeln('Initial State: ', GetEnumName(TypeInfo(TState), Ord(SM.CurrentState)));
    SM.Transition(StateB);
    Writeln('After Transition: ', GetEnumName(TypeInfo(TState), Ord(SM.CurrentState)));
  finally
    SM := nil;
  end;
end.
