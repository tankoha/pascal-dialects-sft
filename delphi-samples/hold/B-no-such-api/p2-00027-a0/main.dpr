program LoggerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  FileLogger = class(TInterfacedObject, ILogger)
  private
    FFile: TextFile;
  public
    constructor Create(const FileName: string);
    destructor Destroy; override;
    procedure Log(const Message: string);
  end;

{ FileLogger }

constructor FileLogger.Create(const FileName: string);
begin
  inherited Create;
  AssignFile(FFile, FileName);
  Rewrite(FFile);
end;

destructor FileLogger.Destroy;
begin
  CloseFile(FFile);
  inherited;
end;

procedure FileLogger.Log(const Message: string);
begin
  WriteLnToFile(FFile, Message);
end;

var
  Logger: ILogger;
begin
  Logger := FileLogger.Create('log.txt');
  try
    Logger.Log('Starting...');
    Logger.Log('Running...');
    Logger.Log('Finished!');
  finally
    Logger := nil;
  end;
  Writeln('Logged messages to file.');
end.
