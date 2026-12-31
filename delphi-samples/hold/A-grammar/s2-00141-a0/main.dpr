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
  if FState = 'START' and Command = 'begin' then
  begin
    FState := 'PROCESSING';
    PrintState;
    Exit;
  end
  else if FState = 'PROCESSING' and Command = 'end' then
  begin
    FState := 'DONE';
    PrintState;
    Exit;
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
  Command: string;
begin
  Machine := TStateMachine.Create;
  try
    while not Eof do
    begin
      ReadLn(Command);
      Machine.ProcessCommand(Command);
    end;
    Machine.PrintResult;
  finally
    Machine.Free;
  end;
end.
