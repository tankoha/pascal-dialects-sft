program DivisionWithException;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  A, B, Quotient, Remainder: Integer;
begin
  try
    A := 10;
    B := 3;

    if B = 0 then
      raise Exception.Create('Division by zero')
    else
    begin
      Quotient := A div B;
      Remainder := A mod B;
      Writeln('Quotient: ', Quotient);
      Writeln('Remainder: ', Remainder);
    end;
  except
    on E: Exception do
      Writeln('Error: Division by zero');
  end;
end.
