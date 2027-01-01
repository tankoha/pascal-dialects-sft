program TestStateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo, StateMachine;

var
  sm: TStateMachine;
begin
  sm := TStateMachine.Create;
  try
    Writeln('Initial state: ', GetEnumName(TypeInfo(TState), Ord(sm.GetState)));
    sm.Start;
    Writeln('After Start: ', GetEnumName(TypeInfo(TState), Ord(sm.GetState)));
    sm.Pause;
    Writeln('After Pause: ', GetEnumName(TypeInfo(TState), Ord(sm.GetState)));
    sm.Resume;
    Writeln('After Resume: ', GetEnumName(TypeInfo(TState), Ord(sm.GetState)));
    sm.Stop;
    Writeln('After Stop: ', GetEnumName(TypeInfo(TState), Ord(sm.GetState)));
  finally
    sm.Free;
  end;
end.
