program DateDifference;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.Math;

type
  DateCalculator = class
  public
    function DaysBetween(const Date1, Date2: string): Integer;
  end;

{ DateCalculator }

function DateCalculator.DaysBetween(const Date1, Date2: string): Integer;
var
  D1, D2: TDateTime;
begin
  D1 := StrToDate(Date1, 'yyyy-mm-dd');
  D2 := StrToDate(Date2, 'yyyy-mm-dd');
  Result := Abs(Round(D2 - D1));
end;

var
  Calculator: DateCalculator;
  Days: Integer;
begin
  Calculator := DateCalculator.Create;
  try
    Days := Calculator.DaysBetween('2023-01-01', '2023-01-10');
    WriteLn(Days);
  finally
    Calculator.Free;
  end;
end.
