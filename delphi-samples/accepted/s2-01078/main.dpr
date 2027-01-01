program LoggerExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
    procedure Log(const Message: string);
  end;

  TFileLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

  TDataProcessor = class
  public
    class function ProcessData(const Data: string; Logger: ILogger): string;
  end;

{ TFileLogger }

procedure TFileLogger.Log(const Message: string);
begin
  WriteLn('Log: ', Message);
end;

{ TDataProcessor }

class function TDataProcessor.ProcessData(const Data: string; Logger: ILogger): string;
begin
  Result := 'Processed: ' + Data;
  Logger.Log('Processing started for: ' + Data);
  Logger.Log('Processing completed for: ' + Data);
end;

var
  Logger: ILogger;
  Result: string;
begin
  Logger := TFileLogger.Create;
  try
    Result := TDataProcessor.ProcessData('sample data', Logger);
    WriteLn(Result);
  finally
    Logger := nil;
  end;
end.
