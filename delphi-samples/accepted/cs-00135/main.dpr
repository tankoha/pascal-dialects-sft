program StateMachine;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo;

type
  TState = (stIdle, stRunning, stError, stSuspended);
  TEvent = (evStart, evStop, evError, evSuspend, evResume);

  IState = interface
    ['{8B520EFC-8C08-4B3C-970F-42824726697A}']
    function HandleEvent(E: TEvent): TState;
  end;

  TIdleState = class(TInterfacedObject, IState)
  public
    function HandleEvent(E: TEvent): TState;
  end;

  TRunningState = class(TInterfacedObject, IState)
  public
    function HandleEvent(E: TEvent): TState;
  end;

  TErrorState = class(TInterfacedObject, IState)
  public
    function HandleEvent(E: TEvent): TState;
  end;

  TSuspendedState = class(TInterfacedObject, IState)
  public
    function HandleEvent(E: TEvent): TState;
  end;

  TStateMachine = class
  private
    FState: TState;
    FStates: array[TState] of IState;
  public
    constructor Create;
    destructor Destroy; override;
    function HandleEvent(E: TEvent): TState;
  end;

{ TIdleState }

function TIdleState.HandleEvent(E: TEvent): TState;
begin
  case E of
    evStart: Result := stRunning;
    evSuspend: Result := stSuspended;
    evError: Result := stError;
    else Result := stIdle;
  end;
end;

{ TRunningState }

function TRunningState.HandleEvent(E: TEvent): TState;
begin
  case E of
    evStop: Result := stIdle;
    evSuspend: Result := stSuspended;
    evError: Result := stError;
    else Result := stRunning;
  end;
end;

{ TErrorState }

function TErrorState.HandleEvent(E: TEvent): TState;
begin
  Result := stError;
end;

{ TSuspendedState }

function TSuspendedState.HandleEvent(E: TEvent): TState;
begin
  case E of
    evResume: Result := stRunning;
    evError: Result := stError;
    else Result := stSuspended;
  end;
end;

{ TStateMachine }

constructor TStateMachine.Create;
begin
  FStates[stIdle] := TIdleState.Create;
  FStates[stRunning] := TRunningState.Create;
  FStates[stError] := TErrorState.Create;
  FStates[stSuspended] := TSuspendedState.Create;
  FState := stIdle;
end;

destructor TStateMachine.Destroy;
begin
  FStates[stIdle] := nil;
  FStates[stRunning] := nil;
  FStates[stError] := nil;
  FStates[stSuspended] := nil;
  inherited;
end;

function TStateMachine.HandleEvent(E: TEvent): TState;
begin
  Result := FStates[FState].HandleEvent(E);
  FState := Result;
end;

var
  Machine: TStateMachine;
  CurrentState: TState;
begin
  Machine := TStateMachine.Create;
  try
    CurrentState := Machine.HandleEvent(evStart);
    Writeln('State after Start: ', GetEnumName(TypeInfo(TState), Ord(CurrentState)));
    CurrentState := Machine.HandleEvent(evStop);
    Writeln('State after Stop: ', GetEnumName(TypeInfo(TState), Ord(CurrentState)));
    CurrentState := Machine.HandleEvent(evSuspend);
    Writeln('State after Suspend: ', GetEnumName(TypeInfo(TState), Ord(CurrentState)));
    CurrentState := Machine.HandleEvent(evResume);
    Writeln('State after Resume: ', GetEnumName(TypeInfo(TState), Ord(CurrentState)));
  finally
    Machine.Free;
  end;
end.
