program CalculatorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ICalculator = interface
    function Calculate(A, B: Integer; Operation: Char): Integer;
  end;

  CalculatorError = class(Exception)
  end;

  BasicCalculator = class(TInterfacedObject, ICalculator)
  public
    function Calculate(A, B: Integer; Operation: Char): Integer;
  end;

{ BasicCalculator }

function BasicCalculator.Calculate(A, B: Integer; Operation: Char): Integer;
begin
  case Operation of
    '+': Result := A + B;
    '-': Result := A - B;
    '*': Result := A * B;
    '/': begin
      if B = 0 then
        raise CalculatorError.Create('Division by zero');
      Result := A div B;
    end;
  else
    raise CalculatorError.Create('Invalid operation');
  end;
end;

var
  Calculator: ICalculator;
  Result: Integer;
begin
  Calculator := BasicCalculator.Create;
  try
    try
      Result := Calculator.Calculate(10, 2, '+');
      Writeln('10 + 2 = ', Result);
      Result := Calculator.Calculate(10, 0, '/'); // This will raise an exception
    except
      on E: CalculatorError do
        Writeln('Division by zero error');
    end;
  finally
    Calculator := nil;
  end;
end.
