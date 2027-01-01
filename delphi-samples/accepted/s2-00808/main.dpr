program StateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults, System.TypInfo;

type
  TState = (Start, Finish);

  TStateMachine<T> = class
  private
    FState: TState;
    FInput: string;
  public
    constructor Create;
    procedure ProcessInput(const Input: string);
    function GetState: TState;
    function ToString: string;
  end;

constructor TStateMachine<T>.Create;
begin
  FState := Start;
end;

procedure TStateMachine<T>.ProcessInput(const Input: string);
begin
  FInput := Input;
  if FInput.Contains('stop') then
    FState := Finish;
end;

function TStateMachine<T>.GetState: TState;
begin
  Result := FState;
end;

function TStateMachine<T>.ToString: string;
begin
  Result := GetEnumName(TypeInfo(TState), Ord(FState));
end;

var
  machine: TStateMachine<string>;
  input: string;
begin
  machine := TStateMachine<string>.Create;
  try
    input := 'stop now';
    Writeln('Current state: ' + machine.ToString);
    machine.ProcessInput(input);
    Writeln('New state: ' + machine.ToString);
  finally
    machine.Free;
  end;
end.
