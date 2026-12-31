unit DateCalculatorUnit;

interface

uses
  System.SysUtils, System.DateUtils;

type
  DateCalculator = class
  public
    function CalculateDuration(StartDate, EndDate: TDate): Integer;
  end;

implementation

function DateCalculator.CalculateDuration(StartDate, EndDate: TDate): Integer;
begin
  Result := DaysBetween(StartDate, EndDate);
end;

end.
