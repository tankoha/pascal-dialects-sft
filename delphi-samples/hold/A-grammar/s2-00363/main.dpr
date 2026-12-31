program SimpleCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    ['{65B490D0-5321-4A34-B78E-28C486A6A3A1}']
    function Add(A, B: Double): Double;
    function Subtract(A, B: Double): Double;
    function Multiply(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

  Calculator = class(TInterfacedObject, ICalculator)
  public
    function Add(A, B: Double): Double;
    function Subtract(A, B: Double): Double;
    function Multiply(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

var
  Calc: ICalculator;
  A, B: Double;
  Op: Char;
  Code: Integer;
begin
  Calc := Calculator.Create;
  Write('Enter first number: ');
  ReadLn(A);
  Code := IOResult;
  if Code <> 0 then
  begin
    Writeln('Error reading number');
    Exit;
  end;

  Write('Enter operator (+, -, *, /): ');
  ReadLn(Op);
  Code := IOResult;
  if Code <> 0 then
  begin
    Writeln('Error reading operator');
    Exit;
  end;

  Write('Enter second number: ');
  ReadLn(B);
  Code := IOResult;
  if Code <> 0 then
  begin
    Writeln('Error reading number');
    Exit;
  end;

  case Op of
    '+': Writeln('Result: ', Calc.Add(A, B):0:2);
    '-': Writeln('Result: ', Calc.Subtract(A, B):0:2);
    '*': Writeln('Result: ', Calc.Multiply(A, B):0:2);
    '/': if B <> 0 then
           Writeln('Result: ', Calc.Divide(A, B):0:2)
         else
           Writeln('Error: Division by zero');
    else
      Writeln('Error: Invalid operator');
  end;
end.

{ Calculator }

function Calculator.Add(A, B: Double): Double;
begin
  Result := A + B;
end;

function Calculator.Subtract(A, B: Double): Double;
begin
  Result := A - B;
end;

function Calculator.Multiply(A, B: Double): Double;
begin
  Result := A * B;
end;

function Calculator.Divide(A, B: Double): Double;
begin
  Result := A / B;
end;
