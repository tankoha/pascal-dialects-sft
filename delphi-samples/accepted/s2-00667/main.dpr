program WeekDays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TDay = (Mon, Tue, Wed, Thu, Fri, Sat, Sun);
  TDaySet = set of TDay;

var
  Day: TDay;
begin
  for var Day in TDaySet do
    Writeln(GetEnumName(TypeInfo(TDay), Ord(Day)));
end.
