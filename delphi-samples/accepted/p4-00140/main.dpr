program TestDateCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, DateCalculatorUnit;

var
  Calc: DateCalculator;
  StartDate, EndDate: TDate;
  Duration: Integer;
begin
  Calc := DateCalculator.Create;
  try
    StartDate := EncodeDate(2023, 1, 1);
    EndDate := EncodeDate(2023, 1, 10);
    Duration := Calc.CalculateDuration(StartDate, EndDate);
    Writeln('Days between ', FormatDateTime('yyyy-mm-dd', StartDate), ' and ', FormatDateTime('yyyy-mm-dd', EndDate), ' is ', Duration);
  finally
    Calc.Free;
  end;
end.
