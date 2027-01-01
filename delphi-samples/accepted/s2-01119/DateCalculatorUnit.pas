unit DateCalculatorUnit;

interface

uses
  System.SysUtils, System.DateUtils;

type
  ICalculator = interface
    function CalculateDateDifference(Date1, Date2: TDate): Integer;
  end;

  DateCalculator = class(TInterfacedObject, ICalculator)
  public
    function CalculateDateDifference(Date1, Date2: TDate): Integer;
  end;

implementation

{ DateCalculator }

function DateCalculator.CalculateDateDifference(Date1, Date2: TDate): Integer;
begin
  Result := DaysBetween(Date1, Date2);
end;

end.
