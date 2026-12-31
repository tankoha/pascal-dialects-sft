program InterfaceException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(Message: string);
  end;

  ELogError = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  TFileLogger = class(TInterfacedObject, ILogger)
  private
    FFileName: string;
  public
    constructor Create(const AFileName: string);
    procedure Log(Message: string);
  end;

constructor ELogError.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

constructor TFileLogger.Create(const AFileName: string);
begin
  inherited Create;
  FFileName := AFileName;
end;

procedure TFileLogger.Log(Message: string);
begin
  if FFileName = 'error.log' then
    raise ELogError.Create('Cannot log to error.log');
  WriteLn('Logged: ', Message);
end;

var
  Logger: ILogger;
begin
  Logger := TFileLogger.Create('output.log');
  try
    Logger.Log('Start');
    Logger.Log('End');
  finally
    Logger := nil;
  end;

  Logger := TFileLogger.Create('error.log');
  try
    Logger.Log('Critical');
  except
    on E: Exception do
      WriteLn('Error: ', E.Message);
  end;
end.
