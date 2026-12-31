program SafeDivision;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDivider = interface
    function Divide(A, B: Integer): Integer;
  end;

  EDivisionByZero = class(Exception)
  end;

  SafeDivider = class(TInterfacedObject, IDivider)
  public
    function Divide(A, B: Integer): Integer;
  end;

function SafeDivider.Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise EDivisionByZero.Create('Division by zero');
  Result := A div B;
end;

var
  divider: IDivider;
begin
  divider := SafeDivider.Create;
  try
    try
      Writeln('Result: ', divider.Divide(10, 2));
      Writeln('Division successful');
    except
      on E: EDivisionByZero do
        Writeln('Division by zero');
    end;
  finally
    divider := nil;
  end;
end.
