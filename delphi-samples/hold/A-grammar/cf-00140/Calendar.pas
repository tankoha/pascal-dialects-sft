unit Calendar;

interface

uses
  System.SysUtils, System.DateUtils;

type
  TDayProc = reference to procedure(const D: TDate);
  TDayPred = reference to function(const D: TDate): Boolean;

  TCalendar = class
  private
    FFirstDay: TDate;
    FLastDay: TDate;
  public
    constructor Create(FirstDay, LastDay: TDate);
    procedure ForEachDay(Proc: TDayProc);
    function CountDays(Pred: TDayPred): Integer;
  end;

implementation

{ TCalendar }

constructor TCalendar.Create(FirstDay, LastDay: TDate);
begin
  FFirstDay := FirstDay;
  FLastDay := LastDay;
end;

procedure TCalendar.ForEachDay(Proc: TDayProc);
var
  D: TDate;
begin
  D := FFirstDay;
  while D <= FLastDay do
  begin
    Proc(D);
    D := IncDay(D);
  end;
end;

function TCalendar.CountDays(Pred: TDayPred): Integer;
var
  D: TDate;
  Count: Integer;
begin
  Count := 0;
  D := FFirstDay;
  while D <= FLastDay do
  begin
    if Pred(D) then
      Inc(Count);
    D := IncDay(D);
  end;
  Result := Count;
end;

end.
