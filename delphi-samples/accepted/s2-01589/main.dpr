program StateMachineDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo, System.Generics.Collections;

type
  InvalidTransitionException = class(Exception);

  TState = (StateA, StateB, StateC);

  StateMachine<TState> = class
  private
    FState: TState;
    FTransitions: TDictionary<TState, TList<TState>>;
  public
    constructor Create(initialState: TState);
    procedure AddTransition(fromState: TState; toState: TState);
    procedure Transition(toState: TState);
    function CurrentState: TState;
    destructor Destroy; override;
  end;

{ StateMachine<TState> }

constructor StateMachine<TState>.Create(initialState: TState);
begin
  inherited Create;
  FState := initialState;
  FTransitions := TDictionary<TState, TList<TState>>.Create;
end;

procedure StateMachine<TState>.AddTransition(fromState: TState; toState: TState);
var
  FTransitionsList: TList<TState>;
begin
  if not FTransitions.TryGetValue(fromState, FTransitionsList) then
  begin
    FTransitionsList := TList<TState>.Create;
    FTransitions.Add(fromState, FTransitionsList);
  end;
  FTransitionsList.Add(toState);
end;

procedure StateMachine<TState>.Transition(toState: TState);
var
  FTransitionsList: TList<TState>;
begin
  if FTransitions.TryGetValue(FState, FTransitionsList) then
  begin
    if FTransitionsList.IndexOf(toState) >= 0 then
      FState := toState
    else
      raise InvalidTransitionException.CreateFmt('Invalid transition from %d to %d', [Ord(FState), Ord(toState)]);
  end
  else
    raise InvalidTransitionException.CreateFmt('No transitions from %d', [Ord(FState)]);
end;

function StateMachine<TState>.CurrentState: TState;
begin
  Result := FState;
end;

destructor StateMachine<TState>.Destroy;
var
  FTransitionsList: TList<TState>;
begin
  for var FTransitionsPair in FTransitions do
  begin
    FTransitionsList := FTransitionsPair.Value;
    FTransitionsList.Free;
  end;
  FTransitions.Free;
  inherited Destroy;
end;

var
  machine: StateMachine<TState>;
begin
  machine := StateMachine<TState>.Create(StateA);
  try
    machine.AddTransition(StateA, StateB);
    machine.AddTransition(StateB, StateC);
    machine.AddTransition(StateC, StateA);

    try
      machine.Transition(StateB);
      machine.Transition(StateC);
      Writeln('Final state: ', GetEnumName(TypeInfo(TState), Ord(machine.CurrentState)));
    except
      on E: InvalidTransitionException do
        Writeln('Error: ', E.Message);
    end;
  finally
    machine.Free;
  end;
end.
