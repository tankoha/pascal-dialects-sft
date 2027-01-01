program CalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculator = interface
    function Add(A, B: Integer): Integer;
    function Subtract(A, B: Integer): Integer;
    function Multiply(A, B: Integer): Integer;
    function Divide(A, B: Integer): Integer;
  end;

  TCalculator = class(TInterfacedObject, ICalculator)
  public
    function Add(A, B: Integer): Integer;
    function Subtract(A, B: Integer): Integer;
    function Multiply(A, B: Integer): Integer;
    function Divide(A, B: Integer): Integer;
  end;

{ TCalculator }

function TCalculator.Add(A, B: Integer): Integer;
begin
  Result := A + B;
end;

function TCalculator.Subtract(A, B: Integer): Integer;
begin
  Result := A - B;
end;

function TCalculator.Multiply(A, B: Integer): Integer;
begin
  Result := A * B;
end;

function TCalculator.Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise EInvalidOp.Create('Cannot divide by zero');
  Result := A div B;
end;

var
  Calc: ICalculator;
begin
  Calc := TCalculator.Create;
  try
    Writeln('Add: ', Calc.Add(5, 3));
    Writeln('Subtract: ', Calc.Subtract(5, 3));
    Writeln('Multiply: ', Calc.Multiply(5, 3));
    try
      Writeln('Divide: ', Calc.Divide(5, 3));
    except
      on E: EInvalidOp do
        Writeln('Error: ', E.Message);
    end;
    try
      Calc.Divide(5, 0);
    except
      on E: EInvalidOp do
        Writeln('Error: ', E.Message);
    end;
  finally
    Calc := nil;
  end;
end.
