unit DateRangeUnit;

interface

uses
  System.SysUtils, System.DateUtils;

type
  TDateRange = record
  private
    FStart: TDateTime;
    FEnd: TDateTime;
  public
    constructor Create(const AStart, AEnd: TDateTime);
    function CountDays: Integer;
  end;

implementation

{ TDateRange }

constructor TDateRange.Create(const AStart, AEnd: TDateTime);
begin
  FStart := AStart;
  FEnd := AEnd;
end;

function TDateRange.CountDays: Integer;
begin
  Result := DaysBetween(FEnd, FStart) + 1;
end;

end.
