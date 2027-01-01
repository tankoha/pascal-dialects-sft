program DaysBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TMonth = (Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec);

var
  Date1, Date2: TDateTime;
  Days: Integer;
begin
  Date1 := EncodeDate(2023, Ord(Mar) + 1, 15);
  Date2 := EncodeDate(2023, Ord(Apr) + 1, 20);
  Days := DaysBetween(Date1, Date2);
  WriteLn('Days between: ', Days);
end.
