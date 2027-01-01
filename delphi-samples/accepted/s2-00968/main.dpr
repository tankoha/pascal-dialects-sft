program CalculatorWithErrorHandling;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TOnError = reference to procedure(const Msg: string);

  Calculator = class
  public
    procedure Divide(Dividend, Divisor: Integer; OnError: TOnError);
  end;

{ Calculator }

procedure Calculator.Divide(Dividend, Divisor: Integer; OnError: TOnError);
begin
  if Divisor = 0 then
    OnError('Error: Division by zero')
  else
    WriteLn(Dividend, ' / ', Divisor, ' = ', Dividend div Divisor);
end;

var
  Calc: Calculator;
begin
  Calc := Calculator.Create;
  try
    Calc.Divide(10, 2, procedure(const Msg: string) begin Writeln(Msg); end);
    Calc.Divide(10, 0, procedure(const Msg: string) begin Writeln(Msg); end);
  finally
    Calc.Free;
  end;
end.
