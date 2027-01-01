program DateSpanTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateSpan = record
    StartDate, EndDate: TDateTime;
    function Days: Integer;
  end;

function TDateSpan.Days: Integer;
var
  StartDay, EndDay: TDateTime;
begin
  StartDay := StartDate;
  EndDay := EndDate;
  Result := DaysBetween(EndDay, StartDay) + 1;
end;

var
  Span: TDateSpan;
begin
  Span.StartDate := EncodeDate(2024, 1, 1);
  Span.EndDate := EncodeDate(2024, 1, 31);
  Writeln('Span from ', FormatDateTime('yyyy-mm-dd', Span.StartDate), ' to ', FormatDateTime('yyyy-mm-dd', Span.EndDate));
  Writeln('Days: ', Span.Days);
end.
