program StateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TState = (Off, On, Standby);
  TStateMachine = class
  private
    FState: TState;
    procedure Transition(const Input: string);
    procedure Action(const Input: string);
  public
    constructor Create;
    procedure ProcessInput(const Input: string);
    function GetState: TState;
  end;

constructor TStateMachine.Create;
begin
  FState := Off;
end;

procedure TStateMachine.Transition(const Input: string);
begin
  case FState of
    Off:
      begin
        if Input = 'on' then
          FState := On
        else if Input = 'standby' then
          FState := Standby;
      end;
    On:
      begin
        if Input = 'off' then
          FState := Off
        else if Input = 'standby' then
          FState := Standby;
      end;
    Standby:
      begin
        if Input = 'on' then
          FState := On
        else if Input = 'off' then
          FState := Off;
      end;
  end;
end;

procedure TStateMachine.Action(const Input: string);
begin
  case FState of
    Off:
      Writeln('System is off.');
    On:
      Writeln('System is on.');
    Standby:
      Writeln('System is in standby mode.');
  end;
end;

procedure TStateMachine.ProcessInput(const Input: string);
begin
  Transition(Input);
  Action(Input);
end;

function TStateMachine.GetState: TState;
begin
  Result := FState;
end;

var
  Machine: TStateMachine;
begin
  Machine := TStateMachine.Create;
  try
    Machine.ProcessInput('on');
    Machine.ProcessInput('standby');
    Machine.ProcessInput('off');
    Machine.ProcessInput('on');
  finally
    Machine.Free;
  end;
end.
