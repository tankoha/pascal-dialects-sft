program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

var
  StartDate, EndDate: TDateTime;
  Days: Integer;
begin
  StartDate := EncodeDate(2020, 1, 1);
  EndDate := EncodeDate(2020, 12, 31);
  Days := DaysBetween(StartDate, EndDate);
  WriteLn('Days between ', DateToStr(StartDate), ' and ', DateToStr(EndDate), ': ', Days);
end.
