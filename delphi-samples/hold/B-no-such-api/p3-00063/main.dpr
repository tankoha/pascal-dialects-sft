program LoggerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  ConsoleLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

var
  Loggers: TList<ILogger>;
  Logger: ILogger;
begin
  Loggers := TList<ILogger>.Create;
  try
    Loggers.Add(ConsoleLogger.Create);
    Loggers.Add(TInterfacedObject.Create(procedure(const Message: string)
      begin
        Writeln('File: ', Message);
      end
    ) as ILogger);

    for var i := 0 to Loggers.Count - 1 do
    begin
      Logger := Loggers[i];
      try
        Logger.Log('Logger ' + IntToStr(i + 1));
      finally
        Logger := nil;
      end;
    end;
  finally
    Loggers.Free;
  end;
end.

{ ConsoleLogger }

procedure ConsoleLogger.Log(const Message: string);
begin
  Writeln('Console: ', Message);
end.
