program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

function DaysBetween(Date1, Date2: TDate): Integer;
var
  D1, D2: TDateTime;
begin
  D1 := EncodeDate(Date1.Year, Date1.Month, Date1.Day);
  D2 := EncodeDate(Date2.Year, Date2.Month, Date2.Day);
  Result := Abs(Round(D2 - D1));
end;

var
  StartDate, EndDate: TDate;
begin
  StartDate.Year := 2023; StartDate.Month := 3; StartDate.Day := 15;
  EndDate.Year := 2023; EndDate.Month := 4; EndDate.Day := 20;
  Writeln('Days between: ', DaysBetween(StartDate, EndDate));
end.
