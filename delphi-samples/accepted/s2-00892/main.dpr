program DateDifference;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDate = array[0..2] of Integer;

  TUtils = class
  class function DaysBetweenDates<T>(Date1, Date2: T): Integer;
  end;

class function TUtils.DaysBetweenDates<T>(Date1, Date2: T): Integer;
var
  D1, D2: TDateTime;
begin
  D1 := EncodeDate(Date1[0], Date1[1], Date1[2]);
  D2 := EncodeDate(Date2[0], Date2[1], Date2[2]);
  Result := DaysBetween(D1, D2);
end;

var
  Date1, Date2: TDate;
begin
  Date1 := [2023, 1, 1];
  Date2 := [2023, 1, 10];
  Writeln('Day difference: ', TUtils.DaysBetweenDates<TDate>(Date1, Date2));
end.
