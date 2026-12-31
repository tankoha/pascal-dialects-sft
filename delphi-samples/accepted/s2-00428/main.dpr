program ExceptionDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Calculator = class
  public
    function Divide(A, B: Integer): Integer;
  end;

{ Calculator }

function Calculator.Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise Exception.Create('Division by zero')
  else
    Result := A div B;
end;

var
  Calc: Calculator;
  Result: Integer;
begin
  Calc := Calculator.Create;
  try
    try
      Calc.Divide(10, 2);
    except
      on E: Exception do
      begin
        Writeln('Error: Division by zero');
        Exit;
      end;
    end;
    Result := Calc.Divide(10, 2);
    Writeln(Result);
  finally
    Calc.Free;
  end;
end.
