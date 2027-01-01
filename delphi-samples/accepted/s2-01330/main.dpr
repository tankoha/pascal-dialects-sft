program ExceptionAndInterfaceDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ICalculable = interface
    function Calculate(const Value: Double): Double;
  end;

  TSquareCalculator = class(TInterfacedObject, ICalculable)
  public
    function Calculate(const Value: Double): Double;
  end;

{ TSquareCalculator }

function TSquareCalculator.Calculate(const Value: Double): Double;
begin
  Result := Value * Value;
end;

var
  Calculator: ICalculable;
begin
  Calculator := TSquareCalculator.Create;
  try
    try
      Writeln(Format('%.1f', [Calculator.Calculate(5.0)]));
    except
      on E: Exception do
        Writeln('Exception caught: ', E.Message);
    end;
  finally
    Calculator := nil;
  end;
end.
