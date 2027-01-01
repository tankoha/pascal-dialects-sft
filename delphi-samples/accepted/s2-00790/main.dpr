program DivisionByZeroDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IDivisible = interface
    function DivideBy(A, B: Integer): Integer;
  end;

  EDivideByZeroError = class(Exception);

  Calculator = class(TInterfacedObject, IDivisible)
  public
    function DivideBy(A, B: Integer): Integer;
  end;

{ Calculator }

function Calculator.DivideBy(A, B: Integer): Integer;
begin
  if B = 0 then
    raise EDivideByZeroError.Create('Division by zero');
  Result := A div B;
end;

var
  Calc: IDivisible;
begin
  Calc := Calculator.Create;
  try
    try
      Writeln(Calc.DivideBy(10, 2));
      Writeln(Calc.DivideBy(10, 0));
    except
      on E: EDivideByZeroError do
        Writeln('Error: Division by zero');
    end;
  finally
    Calc := nil;
  end;
end.
