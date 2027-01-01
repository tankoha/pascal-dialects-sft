program CalculatorProgram;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EDivideByZero = class(Exception)
  end;

  ICalculator = interface
    function Calculate(Dividend, Divisor: Double): Double;
  end;

  TCalculator = class(TInterfacedObject, ICalculator)
  public
    function Calculate(Dividend, Divisor: Double): Double;
  end;

{ TCalculator }

function TCalculator.Calculate(Dividend, Divisor: Double): Double;
begin
  if Divisor = 0 then
    raise EDivideByZero.Create('Division by zero');
  Result := Dividend / Divisor;
end;

var
  Calculator: ICalculator;
  ResultStr: string;
begin
  Calculator := TCalculator.Create;
  try
    ResultStr := Format('%.2f', [Calculator.Calculate(10, 2)]);
    Writeln('Result: ', ResultStr);
    try
      ResultStr := Format('%.2f', [Calculator.Calculate(10, 0)]);
      Writeln('Result: ', ResultStr);
    except
      on E: EDivideByZero do
        Writeln('Error: ', E.Message);
    end;
  finally
    Calculator := nil;
  end;
end.
