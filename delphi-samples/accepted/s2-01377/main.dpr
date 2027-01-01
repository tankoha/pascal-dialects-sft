program ValidateInput;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

type
  EInvalidInput = class(Exception);

var
  S: string;
  I: Integer;
begin
  S := '123';
  try
    if not TryStrToInt(S, I) then
      raise EInvalidInput.Create('Input is not numeric');
    Writeln('Input is valid');
  except
    on E: EInvalidInput do
      Writeln('Error: ', E.Message);
  end;
end.
