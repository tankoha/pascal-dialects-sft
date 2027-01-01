program InterfaceWithAnonymous;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TProc = reference to procedure;

  ILogger = interface
    procedure Log(const Message: string);
    procedure Run(Callback: TProc);
  end;

  App = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
    procedure Run(Callback: TProc);
  end;

{ App }

procedure App.Log(const Message: string);
begin
  Write(Message);
end;

procedure App.Run(Callback: TProc);
begin
  Callback();
  Log('App started');
end;

var
  logger: ILogger;
begin
  logger := App.Create;
  try
    logger.Run(
      procedure
      begin
        Write('Hello');
      end
    );
    Writeln;
  finally
    logger := nil;
  end;
end.
