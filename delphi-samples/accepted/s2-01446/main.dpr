program StateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.TypInfo;

type
  TState = (Off, On);

var
  states: TList<TState>;
  input: TList<Integer>;
  currentState: TState;
begin
  states := TList<TState>.Create;
  input := TList<Integer>.Create;
  try
    input.Add(1);
    input.Add(0);
    input.Add(1);
    input.Add(0);
    input.Add(1);

    currentState := Off;
    states.Add(currentState);
    Writeln('Initial state: ', GetEnumName(TypeInfo(TState), Ord(currentState)));

    for var i := 0 to input.Count - 1 do
    begin
      if input[i] = 1 then
        currentState := TState(Ord(currentState) xor 1)
      else
        currentState := currentState;

      states.Add(currentState);
      Writeln('Input ', input[i], ': state is now ', GetEnumName(TypeInfo(TState), Ord(currentState)));
    end;
  finally
    states.Free;
    input.Free;
  end;
end.
