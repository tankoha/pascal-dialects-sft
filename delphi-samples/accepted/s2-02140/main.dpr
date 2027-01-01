program TestNumberToWords;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, NumberToWords;

var
  Words: string;
begin
  Words := TNumberToWords.NumberToWords<Int64>(123456789);
  Writeln(Words);
end.
