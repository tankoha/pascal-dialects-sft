program SafeDivisionDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDivisible = interface
    function Divide(Dividend, Divisor: Integer): Integer;
  end;

  SafeDivisor = class(TInterfacedObject, IDivisible)
  public
    function Divide(Dividend, Divisor: Integer): Integer;
  end;

function SafeDivisor.Divide(Dividend, Divisor: Integer): Integer;
begin
  if Divisor = 0 then
    raise Exception.Create('Cannot divide by zero')
  else
    Result := Dividend div Divisor;
end;

var
  Divisor: IDivisible;
begin
  Divisor := SafeDivisor.Create;

  try
    try
      Writeln('Result: ', Divisor.Divide(10, 2));
      Writeln('Division successful');
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Divisor := nil;
  end;
end.
