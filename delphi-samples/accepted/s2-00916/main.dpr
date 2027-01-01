program DateDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

function DaysBetweenDates(A, B: TDateTime): Integer;
begin
  Result := DaysBetween(A, B);
end;

var
  Today, FutureDate: TDateTime;
begin
  Today := Now;
  FutureDate := Today + 365;
  WriteLn('Today: ', DateToStr(Today));
  WriteLn('Future date: ', DateToStr(FutureDate));
  WriteLn('Days between: ', DaysBetweenDates(Today, FutureDate));
end.
