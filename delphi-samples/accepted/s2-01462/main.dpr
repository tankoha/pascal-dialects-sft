program SafeDivision;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDivider = interface
    function Divide(a, b: Integer): Integer;
  end;

  EDivisionByZero = class(Exception)
  end;

  SafeDivider = class(TInterfacedObject, IDivider)
  public
    function Divide(a, b: Integer): Integer;
  end;

function SafeDivider.Divide(a, b: Integer): Integer;
begin
  if b = 0 then
    raise EDivisionByZero.Create('Division by zero');
  Result := a div b;
end;

var
  divider: IDivider;
begin
  divider := SafeDivider.Create;
  try
    try
      Writeln('10 / 2 = ', divider.Divide(10, 2));
      Writeln('10 / 0 = ', divider.Divide(10, 0));
    except
      on E: EDivisionByZero do
        Writeln('Error: ', E.Message);
    end;
  finally
    divider := nil;
  end;
end.
