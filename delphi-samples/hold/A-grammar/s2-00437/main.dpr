program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDates = record
    StartDate, EndDate: TDate;
    function DaysBetween: Integer;
  end;

function TDates.DaysBetween: Integer;
begin
  Result := DaysBetween(StartDate, EndDate);
end;

var
  Dates: TDates;
begin
  Dates.StartDate := EncodeDate(2023, 1, 1);
  Dates.EndDate := EncodeDate(2023, 12, 31);
  try
    Writeln('Days between ', DateToStr(Dates.StartDate), ' and ', DateToStr(Dates.EndDate), ': ', Dates.DaysBetween);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
