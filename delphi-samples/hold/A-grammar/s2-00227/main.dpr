program DaysBetweenDates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDate = record
    Year, Month, Day: Integer;
  end;

  TUtils = class
  public
    class function DaysBetween<T>(A, B: T): Integer;
  end;

class function TUtils.DaysBetween<T>(A, B: T): Integer;
var
  D1, D2: TDateTime;
begin
  D1 := EncodeDate(A.Year, A.Month, A.Day);
  D2 := EncodeDate(B.Year, B.Month, B.Day);
  Result := Int64(D2 - D1);
end;

var
  Date1, Date2: TDate;
begin
  Date1.Year := 2023; Date1.Month := 1; Date1.Day := 1;
  Date2.Year := 2023; Date2.Month := 1; Date2.Day := 10;
  Writeln(TUtils.DaysBetween<TDate>(Date1, Date2));
end.
