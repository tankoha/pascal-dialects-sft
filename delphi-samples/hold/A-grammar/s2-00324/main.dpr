program DateDifference;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDayOfWeek = (Mon, Tue, Wed, Thu, Fri, Sat, Sun);

  TDateHelper = class
  public
    class function DaysBetween<T>(Start, End: T): Integer;
  end;

{ TDateHelper }

class function TDateHelper.DaysBetween<T>(Start, End: T): Integer;
var
  Current: T;
begin
  Result := 0;
  Current := Start;
  while Current < End do
  begin
    Inc(Current, 1);
    Inc(Result);
  end;
end;

var
  StartDate, EndDate: TDateTime;
  Days: Integer;
begin
  StartDate := EncodeDate(2023, 1, 1);
  EndDate := EncodeDate(2023, 1, 10);
  Days := TDateHelper.DaysBetween<TDateTime>(StartDate, EndDate);
  WriteLn('Days between ', StartDate, ' and ', EndDate, ': ', Days);
end.
