program DivisionWithException;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TState = (Idle, Dividing, Error);
  EDivideByZero = class(Exception);

var
  state: TState = Idle;
  dividend, divisor: Integer;
  result: Integer;
begin
  dividend := 10;
  divisor := 0;

  state := Dividing;
  try
    if divisor = 0 then
      raise EDivideByZero.Create('Division by zero');
    result := dividend div divisor;
  except
    on E: EDivideByZero do
    begin
      state := Error;
      Writeln('Error: ', E.Message);
    end;
  end;

  if state = Error then
    Writeln('State: Error');
end.
