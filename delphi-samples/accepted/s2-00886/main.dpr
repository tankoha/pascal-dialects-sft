program ExceptionLogging;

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
    constructor Create(AFileName: string);
    procedure Log(const Message: string);
  end;

  ConsoleLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
  end;

{ FileLogger }

constructor FileLogger.Create(AFileName: string);
begin
  FFileName := AFileName;
  // Create the file if it doesn't exist, or clear it if it does
  TFileStream.Create(FFileName, fmCreate or fmOpenReadWrite).Free;
end;

procedure FileLogger.Log(const Message: string);
var
  Stream: TFileStream;
  LineBreak: string;
begin
  LineBreak := #13#10;
  Stream := TFileStream.Create(FFileName, fmOpenWrite);
  try
    Stream.WriteBuffer(Message[1], Length(Message));
    Stream.WriteBuffer(LineBreak[1], Length(LineBreak));
  finally
    Stream.Free;
  end;
end;

{ ConsoleLogger }

procedure ConsoleLogger.Log(const Message: string);
begin
  Writeln(Message);
end;

var
  FileLoggerInst: ILogger;
  ConsoleLoggerInst: ILogger;
  Dividend, Divisor: Integer;
begin
  FileLoggerInst := FileLogger.Create('log.txt');
  ConsoleLoggerInst := ConsoleLogger.Create;

  try
    Dividend := 10;
    Divisor := 0;
    if Divisor = 0 then
      raise Exception.Create('Division by zero');
    Writeln('Result: ', Dividend div Divisor);
  except
    on E: Exception do
    begin
      FileLoggerInst.Log('Exception occurred: ' + E.Message);
      ConsoleLoggerInst.Log('Exception occurred: ' + E.Message);
    end;
  end;

  FileLoggerInst := nil;
  ConsoleLoggerInst := nil;
end.
