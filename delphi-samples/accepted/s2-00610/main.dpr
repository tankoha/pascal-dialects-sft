program InterfaceExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ILogger = interface
    procedure LogMessage(const Message: string);
  end;

  ConsoleLogger = class(TInterfacedObject, ILogger)
  public
    procedure LogMessage(const Message: string);
  end;

{ ConsoleLogger }

procedure ConsoleLogger.LogMessage(const Message: string);
begin
  if Message = '' then
    raise Exception.Create('Message cannot be empty');
  WriteLn('Log: ', Message);
end;

var
  Logger: ILogger;
begin
  Logger := ConsoleLogger.Create;
  try
    Logger.LogMessage('Hello, world!');
    Logger.LogMessage('');
  except
    on E: Exception do
      Writeln('Exception caught: ', E.Message);
  end;
end.
