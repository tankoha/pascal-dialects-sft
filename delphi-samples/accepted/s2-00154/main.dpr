program FactorialCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IFactorialCalculator = interface
    function Calculate(n: Integer): Int64;
  end;

  TFactorialCalculator = class(TInterfacedObject, IFactorialCalculator)
  public
    function Calculate(n: Integer): Int64;
  end;

function TFactorialCalculator.Calculate(n: Integer): Int64;
var
  i: Integer;
  factorialResult: Int64;
begin
  factorialResult := 1;
  for i := 2 to n do
    factorialResult := factorialResult * i;
  Calculate := factorialResult;
end;

var
  calculator: IFactorialCalculator;
begin
  calculator := TFactorialCalculator.Create;
  try
    Writeln('Factorial of 5: ', calculator.Calculate(5));
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
