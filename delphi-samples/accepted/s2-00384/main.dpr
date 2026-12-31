program WorkdayCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDay = (Mon, Tue, Wed, Thu, Fri, Sat, Sun);
  TDaySet = set of TDay;

function IsWorkday(const D: TDay): Boolean;
begin
  Result := (D = Mon) or (D = Tue) or (D = Wed) or (D = Thu) or (D = Fri);
end;

function CountWorkdays(const Days: TDaySet): Integer;
var
  D: TDay;
begin
  Result := 0;
  for D in Days do
    if IsWorkday(D) then
      Inc(Result);
end;

var
  Days1, Days2: TDaySet;
begin
  Days1 := [Mon, Wed, Fri];
  Days2 := [Sat, Sun];
  Writeln(CountWorkdays(Days1));
  Writeln(CountWorkdays(Days2));
end.
