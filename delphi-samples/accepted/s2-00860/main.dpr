program DivideByZeroTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, DivideByZeroErrorUnit;

type
  TProc = reference to procedure;

var
  calc: Calculator;
  handler: TProc;
begin
  calc := Calculator.Create;
  try
    handler := procedure
      begin
        try
          calc.Divide(10, 0);
        except
          on E: DivideByZeroError do
            Writeln('Caught DivideByZeroError: ', E.Message);
        end;
      end;
    handler();
    Writeln(calc.Divide(10, 2));
  finally
    calc.Free;
  end;
end.
