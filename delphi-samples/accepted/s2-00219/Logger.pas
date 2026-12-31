unit Logger;

interface

uses
  System.SysUtils;

type
  ILogger = interface
    procedure Log(const Message: string);
    procedure Error(const Message: string; const E: Exception);
  end;

  TFileLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Message: string);
    procedure Error(const Message: string; const E: Exception);
  end;

implementation

procedure TFileLogger.Log(const Message: string);
begin
  Writeln('LOG: ', Message);
end;

procedure TFileLogger.Error(const Message: string; const E: Exception);
begin
  Writeln('ERROR: ', Message);
  Writeln('Exception: ', E.ClassName, ' - ', E.Message);
end;

end.
