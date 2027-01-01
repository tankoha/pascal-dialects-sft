program InterfaceLogger;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  FileLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

  TLogAction = reference to procedure(const Message: string);

{ FileLogger }

procedure FileLogger.Log(const Message: string);
begin
  Writeln(Message);
end;

var
  Logger: ILogger;
  LogAction: TLogAction;
begin
  Logger := FileLogger.Create;
  try
    LogAction := procedure(const Message: string)
      begin
        Logger.Log(Message);
      end;
    LogAction('Start');
    LogAction('Middle');
    LogAction('End');
  finally
    Logger := nil;
  end;
end.
