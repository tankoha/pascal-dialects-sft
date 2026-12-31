unit Calendar;

interface

uses
  System.SysUtils, System.DateUtils;

type
  TDayProc = reference to procedure(const Date: TDateTime);
  TDayPred = reference to function(const Date: TDateTime): Boolean;

  TCalendar = class
  private
    FStartDate: TDateTime;
    FEndDate: TDateTime;
  public
    constructor Create(const StartDate, EndDate: TDateTime);
    procedure ForEachDay(const Proc: TDayProc);
    function CountDays(const Pred: TDayPred): Integer;
  end;

implementation

{ TCalendar }

constructor TCalendar.Create(const StartDate, EndDate: TDateTime);
begin
  FStartDate := StartDate;
  FEndDate := EndDate;
end;

procedure TCalendar.ForEachDay(const Proc: TDayProc);
var
  CurrentDate: TDateTime;
begin
  CurrentDate := FStartDate;
  while CurrentDate <= FEndDate do
  begin
    Proc(CurrentDate);
    CurrentDate := IncDay(CurrentDate);
  end;
end;

function TCalendar.CountDays(const Pred: TDayPred): Integer;
var
  Count: Integer;
  CurrentDate: TDateTime;
begin
  Count := 0;
  CurrentDate := FStartDate;
  while CurrentDate <= FEndDate do
  begin
    if Pred(CurrentDate) then
      Inc(Count);
    CurrentDate := IncDay(CurrentDate);
  end;
  Result := Count;
end;

end.
