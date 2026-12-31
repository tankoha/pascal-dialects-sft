program DaysBetweenDates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

function CalculateDaysBetween(Start, Finish: TDate): Integer;
var
  StartDate, FinishDate: TDateTime;
begin
  StartDate := EncodeDate(Start.Year, Start.Month, Start.Day);
  FinishDate := EncodeDate(Finish.Year, Finish.Month, Finish.Day);
  Result := DaysBetween(StartDate, FinishDate);
end;

var
  Date1, Date2: TDate;
begin
  Date1.Year := 2023; Date1.Month := 1; Date1.Day := 1;
  Date2.Year := 2023; Date2.Month := 12; Date2.Day := 31;
  Writeln('Days between ', Date1.Year, '/', Date1.Month, '/', Date1.Day,
          ' and ', Date2.Year, '/', Date2.Month, '/', Date2.Day, ' is ',
          CalculateDaysBetween(Date1, Date2));
end.
