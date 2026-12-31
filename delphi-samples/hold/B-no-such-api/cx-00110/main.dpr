program RepeatingDates;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TSchedule = class
  public
    function NextDate(const D: TDateTime): TDateTime; virtual; abstract;
  end;

  TWeekly = class(TSchedule)
  public
    function NextDate(const D: TDateTime): TDateTime; override;
  end;

  TMonthly = class(TSchedule)
  public
    function NextDate(const D: TDateTime): TDateTime; override;
  end;

{ TWeekly }

function TWeekly.NextDate(const D: TDateTime): TDateTime;
begin
  Result := D + 7;
end;

{ TMonthly }

function TMonthly.NextDate(const D: TDateTime): TDateTime;
begin
  IncMonth(D, 1, Result);
end;

var
  StartDate: TDateTime;
  WeeklySchedule: TSchedule;
  MonthlySchedule: TSchedule;
begin
  StartDate := EncodeDate(2024, 1, 31);

  WeeklySchedule := TWeekly.Create;
  try
    Write('Weekly: ');
    var WeeklyDate := StartDate;
    for var I := 1 to 3 do
    begin
      Write(' ' + FormatDateTime('yyyy-mm-dd', WeeklyDate));
      WeeklyDate := WeeklySchedule.NextDate(WeeklyDate);
    end;
    Writeln;
  finally
    WeeklySchedule.Free;
  end;

  MonthlySchedule := TMonthly.Create;
  try
    Write('Monthly: ');
    var MonthlyDate := StartDate;
    for var I := 1 to 3 do
    begin
      Write(' ' + FormatDateTime('yyyy-mm-dd', MonthlyDate));
      MonthlyDate := MonthlySchedule.NextDate(MonthlyDate);
    end;
    Writeln;
  finally
    MonthlySchedule.Free;
  end;
end.
