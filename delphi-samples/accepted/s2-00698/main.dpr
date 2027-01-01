program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.DateUtils, System.SysUtils;

var
  Date1, Date2: TDateTime;
  Days: Integer;
begin
  Date1 := EncodeDate(2023, 1, 1);
  Date2 := EncodeDate(2023, 12, 31);
  Days := DaysBetween(Date1, Date2);
  WriteLn('Days between ', DateToStr(Date1), ' and ', DateToStr(Date2), ' is ', Days);
end.
