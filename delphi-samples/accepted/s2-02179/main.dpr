program TestMeeting;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.TypInfo, MeetingUnit;

var
  Meeting: TMeeting;
begin
  Meeting.Date := EncodeDate(2024, 1, 1); // Monday
  Meeting.Weekday := Monday;
  PrintMeeting(Meeting);
end.
