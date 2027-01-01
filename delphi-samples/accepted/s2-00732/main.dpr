program StateTransition;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TState = (State1, State2, State3);

type
  TStateMachine = record
    CurrentState: TState;
    class function Transition<T>(CurrentState: TState; NewState: TState): TState; static;
  end;

class function TStateMachine.Transition<T>(CurrentState: TState; NewState: TState): TState;
begin
  Result := NewState;
end;

var
  State: TState;
begin
  State := State1;
  WriteLn('Current State: ', GetEnumName(TypeInfo(TState), Ord(State)));

  State := TStateMachine.Transition<TState>(State, State2);
  WriteLn('Transition to State2: ', GetEnumName(TypeInfo(TState), Ord(State)));

  State := TStateMachine.Transition<TState>(State, State3);
  WriteLn('Transition to State3: ', GetEnumName(TypeInfo(TState), Ord(State)));
end.
