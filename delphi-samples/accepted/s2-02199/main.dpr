program TestCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, CalculatorUnit;

var
  Calculator: ICalculator;
begin
  Calculator := SimpleCalculator.Create(
    function(A, B: Integer): Integer
    begin
      Result := A + B;
    end);
  try
    Writeln(Calculator.Compute(5, 3));
  finally
    Calculator := nil;
  end;
end.
