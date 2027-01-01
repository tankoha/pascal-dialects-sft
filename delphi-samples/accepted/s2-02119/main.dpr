program TestDaysOfWeek;

{$APPTYPE CONSOLE}

uses
  DaysOfWeek, System.SysUtils;

var
  MyDate: TDate;
  MyDays: TSetOfDays;
  Result: string;
begin
  MyDate.Day := 15;
  MyDate.Month := 5;
  MyDate.Year := 2023;
  MyDays := [dwWednesday, dwFriday, dwSunday];

  Result := FormatDays(MyDate, MyDays);
  Writeln(Result);
end.
