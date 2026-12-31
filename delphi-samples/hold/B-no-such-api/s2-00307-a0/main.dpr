program MeetingDays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDay = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
  TMeetingDays = set of TDay;

var
  meetingDays: TMeetingDays;
begin
  meetingDays := [Tuesday, Thursday, Saturday];
  for var day in meetingDays do
    Writeln(DayToStr(day));
end.
