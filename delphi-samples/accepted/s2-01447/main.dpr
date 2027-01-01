program MeetingDays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TDayOfWeek = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
  TDate = record
    Year, Month, Day: Integer;
    DOW: TDayOfWeek;
  end;

var
  MeetingDays: set of TDayOfWeek;
  D: TDayOfWeek;
begin
  MeetingDays := [Tuesday, Thursday, Saturday];
  for D in MeetingDays do
    WriteLn(GetEnumName(TypeInfo(TDayOfWeek), Ord(D)));
end.
