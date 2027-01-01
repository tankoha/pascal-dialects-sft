program StateMachineExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IState = interface
    procedure Next;
  end;

  TransitionError = class(Exception)
  end;

  StateMachine = class(TInterfacedObject, IState)
  public
    procedure Next;
  end;

{ StateMachine }

procedure StateMachine.Next;
begin
  raise TransitionError.Create('Invalid state transition');
end;

var
  sm: IState;
begin
  sm := StateMachine.Create;
  try
    try
      sm.Next;
    except
      on E: TransitionError do
        Writeln('State transition failed');
    end;
  finally
    sm := nil;
  end;
end.
