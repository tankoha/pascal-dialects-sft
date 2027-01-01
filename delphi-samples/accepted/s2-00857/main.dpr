program StateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo;

type
  TState = (Idle, Working);
  EStateError = class(Exception);
  TStateMachine = class
  private
    FState: TState;
  public
    constructor Create;
    procedure StartWork;
    procedure FinishWork;
    function GetState: TState;
    procedure PrintState;
  end;

constructor TStateMachine.Create;
begin
  FState := Idle;
end;

procedure TStateMachine.StartWork;
begin
  if FState = Working then
    raise EStateError.Create('Already working');
  FState := Working;
end;

procedure TStateMachine.FinishWork;
begin
  if FState = Idle then
    raise EStateError.Create('Already idle');
  FState := Idle;
end;

function TStateMachine.GetState: TState;
begin
  Result := FState;
end;

procedure TStateMachine.PrintState;
begin
  WriteLn('State: ', GetEnumName(TypeInfo(TState), Integer(FState)));
end;

var
  SM: TStateMachine;
begin
  SM := TStateMachine.Create;
  try
    SM.PrintState;
    SM.StartWork;
    SM.PrintState;
    SM.FinishWork;
    SM.PrintState;
  finally
    SM.Free;
  end;
end.
