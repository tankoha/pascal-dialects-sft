program LoggerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  TFileLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

procedure TFileLogger.Log(const Message: string);
begin
  WriteLn('Log: ', Message);
end;

var
  Logger: ILogger;
begin
  Logger := TFileLogger.Create;
  try
    Logger.Log('Hello, World!');
  finally
    Logger := nil;
  end;
end.
