program CalculatorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntFunc = reference to function(A, B: Integer): Integer;

  Calculator = class
  public
    class function Compute(A, B: Integer; Operation: TIntFunc): Integer;
  end;

class function Calculator.Compute(A, B: Integer; Operation: TIntFunc): Integer;
begin
  Result := Operation(A, B);
end;

var
  Calc: Calculator;
begin
  Calc := Calculator.Create;
  try
    Writeln(Calc.Compute(10, 5, function(A, B: Integer): Integer begin Result := A + B; end));
    Writeln(Calc.Compute(10, 5, function(A, B: Integer): Integer begin Result := A - B; end));
    Writeln(Calc.Compute(10, 5, function(A, B: Integer): Integer begin Result := A * B; end));
    Writeln(Calc.Compute(10, 5, function(A, B: Integer): Integer begin Result := A div B; end));
  finally
    Calc.Free;
  end;
end.
