program InterfaceWithException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(Message: string);
  end;

  TLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(Message: string);
  end;

  TWorker = class
  public
    procedure DoWork;
  end;

procedure TLogger.Log(Message: string);
begin
  WriteLn('Log: ', Message);
end;

procedure TWorker.DoWork;
var
  Logger: ILogger;
begin
  Logger := TLogger.Create;
  try
    Logger.Log('Starting work');
    if 2 = 1 then
      raise Exception.Create('This should not happen');
    Logger.Log('Work completed');
  except
    on E: Exception do
      Logger.Log('Error: ' + E.Message);
  end;
end;

var
  Worker: TWorker;
begin
  Worker := TWorker.Create;
  try
    Worker.DoWork;
  finally
    Worker.Free;
  end;
end.
