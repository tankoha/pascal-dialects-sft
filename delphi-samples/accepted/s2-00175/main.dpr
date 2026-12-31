program DateDifference;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

begin
  Writeln('Days between 2023-10-01 and 2023-10-31: ', DaysBetween(EncodeDate(2023, 10, 1), EncodeDate(2023, 10, 31)));
end.
