program TextReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.StrUtils;

type
  EInvalidInput = class(Exception);

function ProcessText(const Text: string): string;
begin
  Result := UpperCase(Text);
  if Result = '' then
    raise EInvalidInput.Create('Empty input');
end;

var
  InputText: string;
  Report: string;
begin
  InputText := 'Hello World'; // Hardcoded input to avoid reading from stdin
  try
    Report := ProcessText(InputText);
    Writeln('Processed text: ', Report);
  except
    on E: EInvalidInput do
      Writeln('Error: ', E.Message);
  end;
end.
