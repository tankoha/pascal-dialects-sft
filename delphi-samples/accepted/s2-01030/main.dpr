program FloatingPointCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    function Add(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

  MathCalculator = class(TInterfacedObject, ICalculator)
  public
    function Add(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

{ MathCalculator }

function MathCalculator.Add(A, B: Double): Double;
begin
  Result := A + B;
end;

function MathCalculator.Divide(A, B: Double): Double;
begin
  if B = 0.0 then
    raise Exception.Create('Division by zero');
  Result := A / B;
end;

var
  Calculator: ICalculator;
begin
  Calculator := MathCalculator.Create;
  try
    Writeln('Add(3.5, 2.5) = ', Format('%.1f', [Calculator.Add(3.5, 2.5)]));
    try
      Writeln('Divide(10.0, 2.0) = ', Format('%.1f', [Calculator.Divide(10.0, 2.0)]));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
    try
      Writeln('Divide(10.0, 0.0) = Error: Division by zero');
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Calculator := nil;
  end;
end.
