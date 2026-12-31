program Calculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ILogger = interface
    procedure Log(Message: string);
  end;

  TCalculator = class(TInterfacedObject, ILogger)
  public
    function Calculate(A, B: Integer): Integer;
    procedure Log(Message: string);
  end;

procedure TCalculator.Log(Message: string);
begin
  Writeln('LOG: ', Message);
end;

function TCalculator.Calculate(A, B: Integer): Integer;
begin
  if B = 0 then
    raise EInvalidOp.Create('Division by zero');
  Result := A div B;
end;

var
  Calc: TCalculator;
  Result: Integer;
begin
  Calc := TCalculator.Create;
  try
    try
      Calc.Log('Starting calculation');
      Result := Calc.Calculate(10, 0);
      Calc.Log('Calculation completed');
      Writeln('Result: ', Result);
    except
      on E: Exception do
        Calc.Log('Error: ' + E.Message);
    end;
  finally
    Calc.Free;
  end;
end.
