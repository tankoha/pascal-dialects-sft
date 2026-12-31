program CalendarDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, Calendar;

var
  Cal: TCalendar;
  WeekendDays: Integer;
begin
  Cal := TCalendar.Create(EncodeDate(2024, 2, 26), EncodeDate(2024, 3, 3));
  try
    Cal.ForEachDay(
      procedure(const D: TDate)
      begin
        WriteLn(FormatDateTime('yyyy-mm-dd', D));
      end
    );

    WeekendDays := Cal.CountDays(
      function(const D: TDate): Boolean
      begin
        Result := DayOfWeek(D) = 1 or DayOfWeek(D) = 7;
      end
    );

    WriteLn('Weekend days: ', WeekendDays);
  finally
    Cal.Free;
  end;
end.
