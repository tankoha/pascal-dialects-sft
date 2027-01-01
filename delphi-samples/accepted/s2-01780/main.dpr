program TestNumbersExtractor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, NumbersExtractor;

var
  Input: string;
begin
  Input := 'abc123def456';
  Writeln('Input: ', Input);
  Writeln('Extracted numbers: ', ExtractNumbers(Input));

  Input := '789xyz123';
  Writeln('Input: ', Input);
  Writeln('Extracted numbers: ', ExtractNumbers(Input));
end.
