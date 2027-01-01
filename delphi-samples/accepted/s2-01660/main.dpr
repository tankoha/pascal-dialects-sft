program TestStateMachine;

{$APPTYPE CONSOLE}

uses
  StateMachine, System.SysUtils;

type
  TState = (stStart, stA, stEnd);

var
  Machine: TStateMachine<TState>;
begin
  Machine := TStateMachine<TState>.Create;
  try
    Machine.AddState(stStart);
    Machine.AddState(stA);
    Machine.AddState(stEnd);
    Machine.AddTransition(stStart, 'a', stA);
    Machine.AddTransition(stA, 'a', stA);
    Machine.AddTransition(stA, 'b', stEnd);
    Machine.ProcessInput('a a b b');
    Writeln('Final state: ', Machine.CurrentState);
  finally
    Machine.Free;
  end;
end.
