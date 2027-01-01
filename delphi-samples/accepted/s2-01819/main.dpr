program TestDays;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo, Days;

var
  Days: array[1..6] of string = ('Monday', 'Tue', 'Friday', 'Sat', 'Sunday', 'abc');
  D: TDayOfWeek;
begin
  for var S in Days do
  begin
    try
      D := ParseDay(S);
      Writeln(S, ' is ', GetEnumName(TypeInfo(TDayOfWeek), Ord(D)));
    except
      on E: Exception do
        Writeln(S, ' is invalid: ', E.Message);
    end;
  end;
end.
