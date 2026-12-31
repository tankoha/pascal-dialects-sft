program DaysBetweenDates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateCalcFunc = reference to function(const A, B: TDateTime): Integer;
  DateCalculator = class
  public
    function CalculateDaysBetween(const StartDate, EndDate: TDateTime; const Calc: TDateCalcFunc): Integer;
  end;

{ DateCalculator }

function DateCalculator.CalculateDaysBetween(const StartDate, EndDate: TDateTime; const Calc: TDateCalcFunc): Integer;
begin
  Result := Calc(StartDate, EndDate);
end;

var
  Calculator: DateCalculator;
begin
  Calculator := DateCalculator.Create;
  try
    Writeln(Calculator.CalculateDaysBetween(EncodeDate(2023, 1, 1), EncodeDate(2023, 12, 31),
      function(const A, B: TDateTime): Integer
      begin
        Result := DaysBetween(A, B);
      end));
  finally
    Calculator.Free;
  end;
end.
