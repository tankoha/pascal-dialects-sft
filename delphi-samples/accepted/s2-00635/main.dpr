program DateCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateRange = record
    Start, Finish: TDateTime;
  end;

function DaysBetween(Start, Finish: TDateTime): Integer;
begin
  Result := Abs(Round(Finish - Start));
end;

var
  Range: TDateRange;
begin
  Range.Start := EncodeDate(2023, 1, 1);
  Range.Finish := EncodeDate(2023, 12, 31);
  Writeln('Start date: ', FormatDateTime('dd-mm-yyyy', Range.Start));
  Writeln('Finish date: ', FormatDateTime('dd-mm-yyyy', Range.Finish));
  Writeln('Days between: ', DaysBetween(Range.Start, Range.Finish));
end.
