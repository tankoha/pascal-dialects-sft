program InputValidator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TErrorCode = (ecInvalidInput, ecOutOfRange);

  EInputError = class(Exception)
  private
    FErrorCode: TErrorCode;
  public
    constructor Create(const Msg: string; ErrorCode: TErrorCode);
    property ErrorCode: TErrorCode read FErrorCode;
  end;

constructor EInputError.Create(const Msg: string; ErrorCode: TErrorCode);
begin
  inherited Create(Msg);
  FErrorCode := ErrorCode;
end;

var
  Input: Integer;
begin
  Input := 50;
  try
    if (Input < 1) or (Input > 100) then
      raise EInputError.Create('Input is out of range', ecOutOfRange)
    else
      Writeln('Input is valid: ', Input);
  except
    on E: EInputError do
      Writeln('Error: ', E.Message);
  end;
end.
