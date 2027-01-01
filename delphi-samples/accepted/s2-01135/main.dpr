program Weekdays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TWeekday = (wdMonday, wdTuesday, wdWednesday, wdThursday, wdFriday, wdSaturday, wdSunday);
  TWeekdaySet = set of TWeekday;

function CountWeekdays(const Days: TWeekdaySet): Integer;
var
  Count: Integer;
begin
  Count := 0;
  for var Day in Days do
    Count := Count + 1;
  Result := Count;
end;

var
  Days: set of TWeekday;
  Count: Integer;

begin
  Days := [wdMonday, wdWednesday, wdFriday];
  Count := CountWeekdays(Days);
  Writeln('Count: ', Count);
end.
