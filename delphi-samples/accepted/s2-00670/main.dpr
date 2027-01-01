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
    FFileName: string;
  public
    constructor Create(const AFileName: string);
    procedure Log(const Message: string);
  end;

  EInvalidData = class(Exception)
  end;

procedure ProcessData(const Data: string; Logger: ILogger);
begin
  if Data = '' then
    raise EInvalidData.Create('Empty data');
  Logger.Log('Processing: ' + Data);
end;

{ FileLogger }

constructor FileLogger.Create(const AFileName: string);
begin
  FFileName := AFileName;
  // Ensure the file exists
  if not FileExists(FFileName) then
    TFileStream.Create(FFileName, fmCreate).Free;
end;

procedure FileLogger.Log(const Message: string);
var
  FS: TFileStream;
  NewLine: Char;
begin
  NewLine := #13;
  FS := TFileStream.Create(FFileName, fmOpenReadWrite);
  try
    FS.Seek(FS.Size, soFromBeginning);
    FS.WriteBuffer(Message[1], Length(Message));
    FS.WriteBuffer(NewLine, 1);
  finally
    FS.Free;
  end;
end;

var
  Logger: ILogger;
begin
  Logger := FileLogger.Create('log.txt');
  try
    try
      ProcessData('ValidData', Logger);
      ProcessData('', Logger);
    except
      on E: EInvalidData do
        Writeln('Caught exception: ', E.Message);
    end;
  finally
    Logger := nil;
  end;
end.
