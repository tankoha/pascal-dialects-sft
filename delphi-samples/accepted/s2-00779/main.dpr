program DateRangeTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, DateRangeUnit;

var
  Range: TDateRange;
begin
  Range := TDateRange.Create(20240101, 20240110);
  Writeln(Range.CountDays);
end.
