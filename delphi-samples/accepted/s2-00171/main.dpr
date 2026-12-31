program InterfaceLogger;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  ConsoleLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

{ ConsoleLogger }

procedure ConsoleLogger.Log(const Message: string);
begin
  Writeln(Message);
end;

var
  Logger: ILogger;
begin
  Logger := ConsoleLogger.Create;
  try
    Logger.Log('Hello, Delphi!');
  finally
    Logger := nil;
  end;
end.
