program LoggerDemo;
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

  FileLogger = class(TInterfacedObject, ILogger)
  private
    FFileName: string;
  public
    constructor Create(const AFileName: string);
    procedure Log(const Message: string);
  end;

{ ConsoleLogger }

procedure ConsoleLogger.Log(const Message: string);
begin
  Writeln('Console: ', Message);
end;

{ FileLogger }

constructor FileLogger.Create(const AFileName: string);
begin
  if AFileName = '' then
    raise Exception.Create('Filename cannot be empty');
  FFileName := AFileName;
end;

procedure FileLogger.Log(const Message: string);
begin
  Writeln('File ', FFileName, ': ', Message);
end;

var
  ConsoleLoggerInst: ILogger;
  FileLoggerInst: ILogger;
  EmptyFileLoggerInst: ILogger;
begin
  ConsoleLoggerInst := ConsoleLogger.Create;
  try
    ConsoleLoggerInst.Log('Hello from console');
  finally
    ConsoleLoggerInst := nil;
  end;

  FileLoggerInst := FileLogger.Create('log.txt');
  try
    FileLoggerInst.Log('Hello from file');
  finally
    FileLoggerInst := nil;
  end;

  try
    EmptyFileLoggerInst := FileLogger.Create('');
  except
    on E: Exception do
      Writeln('Exception: ', E.Message);
  end;
end.
