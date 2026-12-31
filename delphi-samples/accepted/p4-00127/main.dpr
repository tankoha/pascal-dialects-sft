program CalculateDays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDay = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
  TDaySet = set of TDay;

var
  days: TDay;
  daysSet: TDaySet;
begin
  daysSet := [Monday, Wednesday];

  var totalDays := 0;
  for var d in daysSet do
  begin
    case d of
      Monday, Wednesday, Friday: totalDays := totalDays + 2;
      Tuesday, Thursday: totalDays := totalDays + 3;
      Saturday, Sunday: totalDays := totalDays + 1;
    end;
  end;

  Writeln('Total days: ', totalDays);
end.
