program InterfaceAndException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(Message: string);
  end;

  ELogError = class(Exception);

  Logger = class(TInterfacedObject, ILogger)
  public
    procedure Log(Message: string);
  end;

procedure Logger.Log(Message: string);
begin
  WriteLn('Logged: ', Message);
end;

var
  L: ILogger;
begin
  L := Logger.Create;
  try
    L.Log('Starting...');
    raise ELogError.Create('Error occurred');
  except
    on E: Exception do
      L.Log('Error: ' + E.Message);
  end;
end.
