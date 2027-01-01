program StateMachine;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IState = interface
    function Process(Command: string): IState;
  end;

  TState1 = class(TInterfacedObject, IState)
  public
    function Process(Command: string): IState;
  end;

  TState2 = class(TInterfacedObject, IState)
  public
    function Process(Command: string): IState;
  end;

  TState3 = class(TInterfacedObject, IState)
  public
    function Process(Command: string): IState;
  end;

{ TState1 }

function TState1.Process(Command: string): IState;
begin
  if Command = 'up' then
    Result := TState2.Create
  else if Command = 'down' then
    Result := TState3.Create
  else
    Result := Self;
end;

{ TState2 }

function TState2.Process(Command: string): IState;
begin
  if Command = 'up' then
    Result := TState3.Create
  else if Command = 'down' then
    Result := TState1.Create
  else
    Result := Self;
end;

{ TState3 }

function TState3.Process(Command: string): IState;
begin
  if Command = 'up' then
    Result := TState1.Create
  else if Command = 'down' then
    Result := TState2.Create
  else
    Result := Self;
end;

var
  CurrentState: IState;
  Commands: array of string;
begin
  Commands := ['up', 'down', 'up', 'left', 'up'];
  CurrentState := TState1.Create;
  try
    Writeln('State: State1');
    for var Command in Commands do
    begin
      CurrentState := CurrentState.Process(Command);
      if CurrentState is TState1 then
        Writeln('State: State1')
      else if CurrentState is TState2 then
        Writeln('State: State2')
      else
        Writeln('State: State3');
    end;
  finally
    CurrentState := nil;
  end;
end.
