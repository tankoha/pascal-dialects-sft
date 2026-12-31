program StateMachineDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IMachine = interface
    ['{11111111-1111-1111-1111-111111111111}']
    procedure Transition(Command: string);
    function CurrentState: string;
  end;

  TStateMachine = class(TInterfacedObject, IMachine)
  private
    FState: string;
  public
    constructor Create;
    procedure Transition(Command: string);
    function CurrentState: string;
  end;

{ TStateMachine }

constructor TStateMachine.Create;
begin
  FState := 'Idle';
end;

procedure TStateMachine.Transition(Command: string);
begin
  if Command = 'start' then
  begin
    if FState = 'Idle' then
      FState := 'Running'
    else if FState = 'Stopped' then
      FState := 'Running';
  end
  else if Command = 'stop' then
  begin
    if FState = 'Running' then
      FState := 'Stopped';
  end;
end;

function TStateMachine.CurrentState: string;
begin
  Result := FState;
end;

var
  Machine: IMachine;
begin
  Machine := TStateMachine.Create;
  Writeln(Machine.CurrentState); // Print initial state
  Machine.Transition('start');
  Writeln(Machine.CurrentState);
  Machine.Transition('stop');
  Writeln(Machine.CurrentState);
  Machine.Transition('start');
  Writeln(Machine.CurrentState);
  Machine.Transition('stop');
  Writeln(Machine.CurrentState);
end.
