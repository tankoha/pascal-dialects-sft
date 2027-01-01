unit DaysOfWeek;

interface

uses
  System.SysUtils;

type
  TDayOfWeek = (dwMonday, dwTuesday, dwWednesday, dwThursday, dwFriday, dwSaturday, dwSunday);
  TSetOfDays = set of TDayOfWeek;

  TDate = record
    Day, Month, Year: Integer;
    Days: TSetOfDays;
  end;

function FormatDays(const Date: TDate; Days: TSetOfDays): string;

implementation

function FormatDays(const Date: TDate; Days: TSetOfDays): string;
var
  DayNames: array[TDayOfWeek] of string;
  ResultStr: string;
  i: TDayOfWeek;
  DayCount: Integer;
begin
  DayNames[dwMonday] := 'Monday';
  DayNames[dwTuesday] := 'Tuesday';
  DayNames[dwWednesday] := 'Wednesday';
  DayNames[dwThursday] := 'Thursday';
  DayNames[dwFriday] := 'Friday';
  DayNames[dwSaturday] := 'Saturday';
  DayNames[dwSunday] := 'Sunday';

  ResultStr := '';
  DayCount := 0;

  for i in Days do
  begin
    if DayCount > 0 then
      ResultStr := ResultStr + ', ';
    ResultStr := ResultStr + DayNames[i];
    Inc(DayCount);
  end;

  if DayCount = 0 then
    ResultStr := 'No days found'
  else
    ResultStr := 'Days on or after ' + IntToStr(Date.Day) + '/' + IntToStr(Date.Month) + '/' + IntToStr(Date.Year) + ': ' + ResultStr;

  FormatDays := ResultStr;
end;

end.
