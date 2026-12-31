program ExceptionHandling;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  DivideError = class(Exception)
  end;

  Calculator = class
  public
    function Divide(dividend, divisor: Integer): Integer;
  end;

{ Calculator }

function Calculator.Divide(dividend, divisor: Integer): Integer;
begin
  if divisor = 0 then
    raise DivideError.Create('Division by zero');
  Result := dividend div divisor;
end;

var
  calc: Calculator;
begin
  calc := Calculator.Create;
  try
    try
      Writeln(calc.Divide(10, 2)); // Valid: 10 / 2 = 5
    except
      on E: DivideError do
        Writeln('Error: ', E.Message);
    end;
    try
      Writeln(calc.Divide(5, 0)); // Invalid: division by zero
    except
      on E: DivideError do
        Writeln('Error: ', E.Message);
    end;
    Writeln(calc.Divide(15, 3)); // Valid: 15 / 3 = 5
  finally
    calc.Free;
  end;
end.
