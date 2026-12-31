program DaysOfWeek;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDay = (Mon, Tue, Wed, Thu, Fri, Sat, Sun);
  TDays = set of TDay;

procedure PrintDay(const Day: TDay);
begin
  case Day of
    Mon: WriteLn('Monday');
    Tue: WriteLn('Tuesday');
    Wed: WriteLn('Wednesday');
    Thu: WriteLn('Thursday');
    Fri: WriteLn('Friday');
    Sat: WriteLn('Saturday');
    Sun: WriteLn('Sunday');
  end;
end;

var
  MyDays: TDays = [Mon, Wed, Fri, Sun];
  PrintProc: procedure(const Day: TDay);
begin
  PrintProc := PrintDay;
  for var Day in MyDays do
    PrintProc(Day);
end.
