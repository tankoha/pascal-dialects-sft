program StateMachineDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IState = interface
  ['{B83D849B-1A6F-4C1A-9A2B-8C3D4E5F6A7B}']
    procedure Enter;
    procedure Execute;
    procedure Exit;
    function Transition(input: string; out nextState: IState): Boolean;
  end;

  StateA = class(TInterfacedObject, IState)
  public
    procedure Enter;
    procedure Execute;
    procedure Exit;
    function Transition(input: string; out nextState: IState): Boolean;
  end;

  StateB = class(TInterfacedObject, IState)
  public
    procedure Enter;
    procedure Execute;
    procedure Exit;
    function Transition(input: string; out nextState: IState): Boolean;
  end;

  StateC = class(TInterfacedObject, IState)
  public
    procedure Enter;
    procedure Execute;
    procedure Exit;
    function Transition(input: string; out nextState: IState): Boolean;
  end;

  StateMachine = class
  private
    FCurrentState: IState;
    procedure TransitionTo(newState: IState);
  public
    constructor Create;
    procedure Run(inputs: array of string);
  end;

{ StateA }

procedure StateA.Enter;
begin
  WriteLn('Entered State A');
end;

procedure StateA.Execute;
begin
  WriteLn('Executing State A');
end;

procedure StateA.Exit;
begin
  WriteLn('Exiting State A');
end;

function StateA.Transition(input: string; out nextState: IState): Boolean;
begin
  if input = 'B' then
  begin
    nextState := StateB.Create;
    Result := True;
  end
  else
    Result := False;
end;

{ StateB }

procedure StateB.Enter;
begin
  WriteLn('Entered State B');
end;

procedure StateB.Execute;
begin
  WriteLn('Executing State B');
end;

procedure StateB.Exit;
begin
  WriteLn('Exiting State B');
end;

function StateB.Transition(input: string; out nextState: IState): Boolean;
begin
  if input = 'C' then
  begin
    nextState := StateC.Create;
    Result := True;
  end
  else if input = 'A' then
  begin
    nextState := StateA.Create;
    Result := True;
  end
  else
    Result := False;
end;

{ StateC }

procedure StateC.Enter;
begin
  WriteLn('Entered State C');
end;

procedure StateC.Execute;
begin
  WriteLn('Executing State C');
end;

procedure StateC.Exit;
begin
  WriteLn('Exiting State C');
end;

function StateC.Transition(input: string; out nextState: IState): Boolean;
begin
  if input = 'A' then
  begin
    nextState := StateA.Create;
    Result := True;
  end
  else
    Result := False;
end;

{ StateMachine }

constructor StateMachine.Create;
begin
  FCurrentState := StateA.Create;
  FCurrentState.Enter;
end;

procedure StateMachine.TransitionTo(newState: IState);
begin
  FCurrentState.Exit;
  FCurrentState := newState;
  FCurrentState.Enter;
end;

procedure StateMachine.Run(inputs: array of string);
var
  i: Integer;
  nextState: IState;
  transitioned: Boolean;
begin
  for i := Low(inputs) to High(inputs) do
  begin
    FCurrentState.Execute;

    transitioned := FCurrentState.Transition(inputs[i], nextState);
    if transitioned then
      TransitionTo(nextState);
  end;
end;

var
  sm: StateMachine;
  inputs: array[0..2] of string;
begin
  inputs[0] := 'B';
  inputs[1] := 'C';
  inputs[2] := 'A';

  sm := StateMachine.Create;
  try
    sm.Run(inputs);
  finally
    sm.Free;
  end;
end.
