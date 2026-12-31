program DaysBetweenDates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

function DaysBetween(Start, End: TDate): Integer;
var
  StartDate, EndDate: TDateTime;
begin
  StartDate := EncodeDate(Start.Year, Start.Month, Start.Day);
  EndDate := EncodeDate(End.Year, End.Month, End.Day);
  Result := DaysBetween(StartDate, EndDate);
end;

var
  Date1, Date2: TDate;
begin
  Date1.Year := 2023; Date1.Month := 1; Date1.Day := 1;
  Date2.Year := 2023; Date2.Month := 12; Date2.Day := 31;
  Writeln('Days between ', Date1.Year, '/', Date1.Month, '/', Date1.Day,
          ' and ', Date2.Year, '/', Date2.Month, '/', Date2.Day, ' is ',
          DaysBetween(Date1, Date2));
end.
