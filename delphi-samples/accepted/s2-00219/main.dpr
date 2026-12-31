program TestLogger;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Logger;

var
  Logger: ILogger;
  N, D: Integer;
begin
  Logger := TFileLogger.Create;
  try
    Logger.Log('Starting the program');
    N := 10;
    D := 0;
    try
      N := N div D;
    except
      on E: Exception do
        Logger.Error('Division failed', E);
    end;
    Logger.Log('Program completed');
  finally
    Logger := nil;
  end;
end.
