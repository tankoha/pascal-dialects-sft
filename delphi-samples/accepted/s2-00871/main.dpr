program DaysOfWeek;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TDay = (Mon, Tue, Wed, Thu, Fri, Sat, Sun);
  TDaySet = set of TDay;

var
  Days: TDaySet;
  D: TDay;
begin
  Days := [Mon, Wed, Fri];
  for D in Days do
    Writeln(GetEnumName(TypeInfo(TDay), Ord(D)));
end.
