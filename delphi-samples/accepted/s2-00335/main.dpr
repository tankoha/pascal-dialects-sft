program DateCalc;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateRange = record
    StartDate, EndDate: TDateTime;
    constructor Create(S, E: TDateTime);
    function Duration: Integer;
    function AddDays(Days: Integer; Date: TDateTime): TDateTime;
  end;

constructor TDateRange.Create(S, E: TDateTime);
begin
  StartDate := S;
  EndDate := E;
end;

function TDateRange.Duration: Integer;
begin
  Result := DaysBetween(StartDate, EndDate) + 1;
end;

function TDateRange.AddDays(Days: Integer; Date: TDateTime): TDateTime;
begin
  Result := IncDay(Date, Days);
end;

var
  Range: TDateRange;
begin
  Range := TDateRange.Create(EncodeDate(2023, 10, 1), EncodeDate(2023, 10, 5));
  Writeln('Duration: ', Range.Duration, ' days');
  Writeln('Start date + 2 days: ', FormatDateTime('yyyy-mm-dd', Range.AddDays(2, Range.StartDate)));
end.
