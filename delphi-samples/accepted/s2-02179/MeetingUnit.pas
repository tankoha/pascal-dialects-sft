unit MeetingUnit;

interface

type
  TWeekday = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
  TMeeting = record
    Date: TDate;
    Weekday: TWeekday;
  end;

procedure PrintMeeting(const Meeting: TMeeting);

implementation

uses
  System.SysUtils, System.DateUtils, System.TypInfo;

procedure PrintMeeting(const Meeting: TMeeting);
begin
  WriteLn('Meeting on ', DateToStr(Meeting.Date), ' (', GetEnumName(TypeInfo(TWeekday), Ord(Meeting.Weekday)), ')');
end;

end.
