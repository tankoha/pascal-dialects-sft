program TestStringUtils;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, StringUtils;

var
  SampleText: string;
  LowerText, UpperText, OriginalText: string;
begin
  SampleText := 'Hello World!';

  LowerText := TStringCaseHelper.ChangeCase<string>(SampleText, scLower);
  UpperText := TStringCaseHelper.ChangeCase<string>(SampleText, scUpper);
  OriginalText := TStringCaseHelper.ChangeCase<string>(SampleText, scOriginal);

  Writeln('Lowercase: ', LowerText);
  Writeln('Uppercase: ', UpperText);
  Writeln('Original: ', OriginalText);
end.
