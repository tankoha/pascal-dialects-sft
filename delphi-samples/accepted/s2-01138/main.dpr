program InterfaceAndException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(Message: string);
  end;

  TFileLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(Message: string);
  end;

  ELoggingError = class(Exception)
  public
    constructor Create(Message: string);
  end;

{ TFileLogger }

procedure TFileLogger.Log(Message: string);
begin
  WriteLn('Logged: ', Message);
end;

{ ELoggingError }

constructor ELoggingError.Create(Message: string);
begin
  inherited Create(Message);
end;

var
  Logger: ILogger;
begin
  Logger := TFileLogger.Create;
  try
    Logger.Log('Hello, world!');
    raise ELoggingError.Create('Test exception');
  except
    on E: Exception do
      Writeln('Caught exception: ', E.Message);
  end;
end.
