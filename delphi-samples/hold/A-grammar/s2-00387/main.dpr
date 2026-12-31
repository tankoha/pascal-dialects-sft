program ExceptionHandlingWithInterface;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ILogger = interface
  ['{F5B3F79A-4C3A-4B2B-9A3C-3B79A4C3B79A}']
    procedure Log(const Message: string);
  end;

  FileLogger = class(TInterfacedObject, ILogger)
  private
    FLogFile: TextFile;
  public
    constructor Create(const FileName: string);
    destructor Destroy; override;
    procedure Log(const Message: string);
  end;

  TProc = reference to procedure;

{ FileLogger }

constructor FileLogger.Create(const FileName: string);
begin
  inherited Create;
  AssignFile(FLogFile, FileName);
  Rewrite(FLogFile);
end;

destructor FileLogger.Destroy;
begin
  CloseFile(FLogFile);
  inherited;
end;

procedure FileLogger.Log(const Message: string);
begin
  WriteLn(FLogFile, Message);
end;

var
  Logger: ILogger;
  AnonMethod: TProc;
  Result: Integer;
begin
  Logger := FileLogger.Create('log.txt');
  try
    AnonMethod :=
      procedure
      begin
        Result := 0;
        try
          Result := 10 div (0);
        except
          on E: Exception do
            Logger.Log('Exception: ' + E.Message);
        end;
      end;
    AnonMethod();
    WriteLn('Result: ', Result);
  finally
    Logger := nil;
  end;
end.
