program TestCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, MathUtils;

var
  Calc: Calculator;
  Numbers: TList<Integer>;
begin
  Calc := Calculator.Create;
  try
    Numbers := TList<Integer>.Create;
    try
      Numbers.Add(1);
      Numbers.Add(2);
      Numbers.Add(3);
      Numbers.Add(4);
      Numbers.Add(5);
      Writeln('Sum = ', Calc.Sum(Numbers));
    finally
      Numbers.Free;
    end;
  finally
    Calc.Free;
  end;
end.
