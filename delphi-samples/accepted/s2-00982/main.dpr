program CalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    function Calculate(A, B: Integer): Integer;
  end;

  ESumTooLarge = class(Exception)
  end;

  Calculator = class(TInterfacedObject, ICalculator)
  public
    function Calculate(A, B: Integer): Integer;
  end;

function Calculator.Calculate(A, B: Integer): Integer;
begin
  if A + B > 100 then
    raise ESumTooLarge.Create('Sum exceeds 100');
  Result := A + B;
end;

var
  Calc: ICalculator;
begin
  Calc := Calculator.Create;
  try
    try
      Calc.Calculate(50, 60);
    except
      on E: ESumTooLarge do
        Writeln('Sum too large!');
    end;
  finally
    Calc := nil;
  end;
end.
