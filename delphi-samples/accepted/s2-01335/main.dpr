program LoggerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TLogger = interface
    procedure Log(const Message: String);
  end;

  TFileLogger = class(TInterfacedObject, TLogger)
  public
    procedure Log(const Message: String);
  end;

  TWorker = class
  public
    procedure DoWork(Logger: TLogger);
  end;

procedure TFileLogger.Log(const Message: String);
var
  FileStream: TFileStream;
  CarriageReturn: Char;
  LineFeed: Char;
begin
  CarriageReturn := #13;
  LineFeed := #10;
  FileStream := TFileStream.Create('log.txt', fmCreate);
  try
    FileStream.Write(Message[1], Length(Message));
    FileStream.Write(CarriageReturn, 1);
    FileStream.Write(LineFeed, 1);
  finally
    FileStream.Free;
  end;
end;

procedure TWorker.DoWork(Logger: TLogger);
begin
  Writeln('Starting work...');
  Logger.Log('Worker started');
  // Work happens here
  Logger.Log('Worker finished');
  Writeln('Work done!');
end;

var
  Worker: TWorker;
  Logger: TLogger;
begin
  Worker := TWorker.Create;
  Logger := TFileLogger.Create;
  try
    Worker.DoWork(Logger);
  finally
    Worker.Free;
  end;
end.
