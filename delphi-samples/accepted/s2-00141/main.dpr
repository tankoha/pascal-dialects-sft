program StateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TStateMachine = class
  private
    FState: string;
    FCounter: Integer;
  public
    constructor Create;
    procedure ProcessCommand(const Command: string);
    procedure PrintState;
    procedure PrintResult;
  end;

constructor TStateMachine.Create;
begin
  FState := 'START';
  FCounter := 0;
end;

procedure TStateMachine.ProcessCommand(const Command: string);
begin
  if (FState = 'START') and (Command = 'begin') then
  begin
    FState := 'PROCESSING';
  end
  else if (FState = 'PROCESSING') and (Command = 'end') then
  begin
    FState := 'DONE';
  end
  else if FState = 'PROCESSING' then
  begin
    Inc(FCounter);
  end;
  PrintState;
end;

procedure TStateMachine.PrintState;
begin
  Writeln('State: ', FState);
end;

procedure TStateMachine.PrintResult;
begin
  Writeln('Total commands in PROCESSING: ', FCounter);
end;

var
  Machine: TStateMachine;
  Commands: TStringList;
  i: Integer;
begin
  Machine := TStateMachine.Create;
  Commands := TStringList.Create;
  try
    Commands.Add('begin');
    Commands.Add('foo');
    Commands.Add('bar');
    Commands.Add('end');

    for i := 0 to Commands.Count - 1 do
      Machine.ProcessCommand(Commands[i]);

    Machine.PrintResult;
  finally
    Commands.Free;
    Machine.Free;
  end;
end.
