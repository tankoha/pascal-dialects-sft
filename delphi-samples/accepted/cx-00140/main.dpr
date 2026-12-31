program TestCalendar;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, Calendar;

var
  Calendar: TCalendar;
  StartDate, EndDate: TDateTime;
begin
  StartDate := EncodeDate(2024, 2, 26);
  EndDate := EncodeDate(2024, 3, 3);
  Calendar := TCalendar.Create(StartDate, EndDate);
  try
    Calendar.ForEachDay(
      procedure(const Date: TDateTime)
      begin
        WriteLn(FormatDateTime('yyyy-mm-dd', Date));
      end
    );

    Writeln('Weekend days: ', Calendar.CountDays(
      function(const Date: TDateTime): Boolean
      begin
        Result := (DayOfWeek(Date) = 7) or (DayOfWeek(Date) = 1);
      end
    ));
  finally
    Calendar.Free;
  end;
end.
