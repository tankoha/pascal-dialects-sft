program DateDifference;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateRange = record
    Start, Finish: TDateTime;
  end;

  TDateDiff = function(const A, B: TDateTime): Integer;

function CalculateDays(const Range: TDateRange): Integer;
var
  Diff: TDateDiff;
begin
  Diff := function(const A, B: TDateTime): Integer
    begin
      Result := DaysBetween(A, B);
    end;
  Result := Diff(Range.Start, Range.Finish);
end;

procedure PrintDateRange(const Range: TDateRange);
begin
  Writeln('Start: ', FormatDateTime('yyyy-mm-dd', Range.Start));
  Writeln('Finish: ', FormatDateTime('yyyy-mm-dd', Range.Finish));
end;

var
  Range: TDateRange;
  Days: Integer;
begin
  Range.Start := EncodeDate(2023, 1, 1);
  Range.Finish := EncodeDate(2023, 1, 10);
  PrintDateRange(Range);
  Days := CalculateDays(Range);
  Writeln('Days between: ', Days);
end.
