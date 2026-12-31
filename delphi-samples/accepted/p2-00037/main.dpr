program DaysBetween;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

var
  Start, Finish: TDateTime;
  Days: Integer;
begin
  Start := EncodeDate(2023, 1, 1);
  Finish := EncodeDate(2023, 12, 31);

  Days := DateUtils.DaysBetween(Start, Finish);

  WriteLn('Days between ', DateToStr(Start), ' and ', DateToStr(Finish), ' is ', Days);
end.
