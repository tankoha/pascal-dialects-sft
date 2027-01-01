program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

var
  Date1, Date2: TDateTime;
  Days: Integer;
begin
  Date1 := EncodeDate(2023, 1, 1);
  Date2 := EncodeDate(2023, 12, 31);
  Days := DaysBetween(Date1, Date2);
  WriteLn('Days between ', FormatDateTime('yyyy-mm-dd', Date1), ' and ', FormatDateTime('yyyy-mm-dd', Date2), ': ', Days);
end.
