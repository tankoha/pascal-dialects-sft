program ExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  MyException = class(Exception)
  end;

function Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise MyException.Create('Division by zero');
  Result := A div B;
end;

var
  Result: Integer;
begin
  try
    Result := Divide(10, 0);
  except
    on E: MyException do
      Writeln('Error: ', E.Message);
  end;
end.
