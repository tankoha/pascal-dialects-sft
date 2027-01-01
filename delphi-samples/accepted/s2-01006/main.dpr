program StateCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    ['{95B34050-8530-4A5B-9C85-308530853085}']
    function Add(A, B: Double): Double;
    function Subtract(A, B: Double): Double;
    function Multiply(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

  TCalculator = class(TInterfacedObject, ICalculator)
  public
    function Add(A, B: Double): Double;
    function Subtract(A, B: Double): Double;
    function Multiply(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

  EInvalidOperation = class(Exception);
  EDivisionByZero = class(Exception);

{ TCalculator }

function TCalculator.Add(A, B: Double): Double;
begin
  Result := A + B;
end;

function TCalculator.Subtract(A, B: Double): Double;
begin
  Result := A - B;
end;

function TCalculator.Multiply(A, B: Double): Double;
begin
  Result := A * B;
end;

function TCalculator.Divide(A, B: Double): Double;
begin
  if B = 0 then
    raise EDivisionByZero.Create('Division by zero');
  Result := A / B;
end;

var
  Calc: ICalculator;
begin
  Calc := TCalculator.Create;
  try
    try
      Writeln(IntToStr(Round(Calc.Add(1, 2))));
      Writeln(IntToStr(Round(Calc.Subtract(1, 2))));
      Writeln(IntToStr(Round(Calc.Multiply(2, 3))));
      Writeln(IntToStr(Round(Calc.Divide(4, 2))));
      Writeln(IntToStr(Round(Calc.Add(1, 2)))); // Invalid operation
      Writeln(Calc.Divide(5, 0));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Calc := nil;
  end;
end.
