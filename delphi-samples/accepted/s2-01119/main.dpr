program TestDateCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, DateCalculatorUnit;

type
  TTestProc = reference to procedure(Calc: ICalculator);

procedure RunTest(Calc: ICalculator);
var
  Date1, Date2: TDate;
  Days: Integer;
begin
  Date1 := EncodeDate(2023, 1, 1);
  Date2 := EncodeDate(2023, 12, 31);
  Days := Calc.CalculateDateDifference(Date1, Date2);
  WriteLn(Days);
end;

var
  Calc: ICalculator;
  TestProc: TTestProc;
begin
  Calc := DateCalculator.Create;
  TestProc := procedure(Calc: ICalculator) begin RunTest(Calc); end;
  TestProc(Calc);
end.
