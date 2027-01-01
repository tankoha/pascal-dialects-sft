program DivisionByZeroHandler;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    function Add(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

  TBasicCalculator = class(TInterfacedObject, ICalculator)
  public
    function Add(A, B: Double): Double;
    function Divide(A, B: Double): Double;
  end;

function TBasicCalculator.Add(A, B: Double): Double;
begin
  Result := A + B;
end;

function TBasicCalculator.Divide(A, B: Double): Double;
begin
  if B = 0 then
    raise Exception.Create('Division by zero');
  Result := A / B;
end;

var
  Calculator: ICalculator;
  Sum: Double;
begin
  Calculator := TBasicCalculator.Create;
  try
    Sum := Calculator.Add(5.5, 3.2);
    try
      Calculator.Divide(Sum, 0);
    except
      on E: Exception do
        Writeln('Division by zero occurred');
    end;
  finally
    Calculator := nil;
  end;
end.
