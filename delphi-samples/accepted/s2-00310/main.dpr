program ExceptionHandlingWithInterfaces;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EDivisionByZero = class(Exception);
  IDivider = interface
    ['{0E6E5E3B-763D-4B4A-BC6E-1E11A3A4B5C6}']
    function Divide(Dividend, Divisor: Integer): Integer;
  end;

  SafeDivider = class(TInterfacedObject, IDivider)
  public
    function Divide(Dividend, Divisor: Integer): Integer;
  end;

{ SafeDivider }

function SafeDivider.Divide(Dividend, Divisor: Integer): Integer;
begin
  if Divisor = 0 then
    raise EDivisionByZero.Create('Division by zero is not allowed.');
  Result := Dividend div Divisor;
end;

var
  Divider: IDivider;
begin
  Divider := SafeDivider.Create;
  try
    try
      Writeln(Divider.Divide(10, 0));
    except
      on E: EDivisionByZero do
        Writeln('Error: ', E.Message);
    end;
  finally
    Divider := nil;
  end;
end.
