program SafeDivision;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EDivideByZero = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

constructor EDivideByZero.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

function SafeDivide(Dividend, Divisor: Integer): Float;
begin
  if Divisor = 0 then
    raise EDivideByZero.Create('Denominator is zero')
  else
    Result := Dividend / Divisor;
end;

var
  A, B: Integer;
  Result: Float;
begin
  A := 10;
  B := 0;

  try
    Result := SafeDivide(A, B);
    WriteLn('Result: ', Result:0:2);
  except
    on E: EDivideByZero do
      WriteLn('Division by zero');
  end;
end.
