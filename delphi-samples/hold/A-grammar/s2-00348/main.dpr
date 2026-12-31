program WeekdayCount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TWeekday = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
  TWeekdaySet = set of TWeekday;

  TSetHelper<E> = set of E;
  TSetCounter = class
  public
    class function CountSetElements<E>(s: TSetHelper<E>): Integer;
  end;

class function TSetCounter.CountSetElements<E>(s: TSetHelper<E>): Integer;
begin
  Result := 0;
  for var x in s do
    Inc(Result);
end;

var
  days: TWeekdaySet;
  count: Integer;
begin
  days := [Monday, Wednesday, Friday];
  count := TSetCounter.CountSetElements<TWeekday>(days);
  WriteLn('Number of weekdays: ', count);
end.
