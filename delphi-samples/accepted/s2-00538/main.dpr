program Calculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ICalculator = interface
    ['{12345678-1234-1234-1234-123456789ABC}']
    function Divide(A, B: Integer): Integer;
  end;

  TCalculator = class(TInterfacedObject, ICalculator)
  public
    function Divide(A, B: Integer): Integer;
  end;

function TCalculator.Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise Exception.Create('Division by zero');
  Result := A div B;
end;

var
  Calc: ICalculator;
begin
  Calc := TCalculator.Create;
  try
    try
      Writeln(Calc.Divide(10, 2));
      Writeln(Calc.Divide(10, 0));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Calc := nil;
  end;
end.
