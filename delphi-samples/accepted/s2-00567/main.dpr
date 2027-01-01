program ExceptionHandlingDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  MyException = class(Exception)
  end;

  TProc = reference to procedure;
  Logger = class
  public
    procedure Log(Operation: TProc);
  end;

{ Logger }

procedure Logger.Log(Operation: TProc);
begin
  try
    Operation();
  except
    on E: Exception do
      Writeln('Exception caught');
  end;
end;

var
  LoggerInstance: Logger;
begin
  LoggerInstance := Logger.Create;
  try
    LoggerInstance.Log(
      procedure
      begin
        raise MyException.Create('Test exception');
      end
    );
    LoggerInstance.Log(
      procedure
      begin
        Writeln('Success');
      end
    );
  finally
    LoggerInstance.Free;
  end;
end.
