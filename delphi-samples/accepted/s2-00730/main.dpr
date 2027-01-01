program StateMachineDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IStateMachine = interface
    procedure Run(value: Integer);
  end;

  ENegativeValue = class(Exception)
  end;

  TStateMachine = class(TInterfacedObject, IStateMachine)
  public
    procedure Run(value: Integer);
  end;

procedure TStateMachine.Run(value: Integer);
begin
  if value < 0 then
    raise ENegativeValue.Create('Negative value not allowed');
  Writeln('Processing value: ', value);
end;

var
  machine: IStateMachine;
begin
  machine := TStateMachine.Create;
  try
    machine.Run(10); // Valid input
    machine.Run(-5); // Should raise exception
  except
    on E: ENegativeValue do
      Writeln('Error: ', E.Message);
  end;
end.
