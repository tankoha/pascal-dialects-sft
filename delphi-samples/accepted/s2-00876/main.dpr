program MonthsBetweenDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateRange = record
    StartDate, EndDate: TDateTime;
  end;

function MonthsBetween(const Range: TDateRange): Integer;
var
  StartMonth, EndMonth: Word;
  TempYear, TempMonth, TempDay: Word;
begin
  DecodeDate(Range.StartDate, TempYear, StartMonth, TempDay);
  DecodeDate(Range.EndDate, TempYear, EndMonth, TempDay);
  Result := Integer(EndMonth) - Integer(StartMonth);
end;

var
  Range: TDateRange;
begin
  Range.StartDate := EncodeDate(2023, 1, 15);
  Range.EndDate := EncodeDate(2023, 3, 20);
  Writeln('Months between: ', MonthsBetween(Range));
end.
