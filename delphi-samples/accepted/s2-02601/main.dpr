program TestDateFormatter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, DateFormatterUnit;

var
  Formatter: DateFormatter;
begin
  Formatter := DateFormatter.Create;
  try
    Writeln(Formatter.FormatDate(2023, 12, 25));
  finally
    Formatter.Free;
  end;
end.
