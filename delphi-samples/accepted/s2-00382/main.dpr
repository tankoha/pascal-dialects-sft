program InterfaceExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  CustomException = class(Exception);

  FileLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

{ FileLogger }

procedure FileLogger.Log(const Message: string);
begin
  WriteLn('Log: ', Message);
end;

var
  Logger: ILogger;
begin
  Logger := FileLogger.Create;
  try
    Logger.Log('Starting program');
    raise CustomException.Create('Something went wrong');
  except
    on E: CustomException do
      begin
        Logger.Log('Caught exception: ' + E.Message);
      end;
  end;
end.
