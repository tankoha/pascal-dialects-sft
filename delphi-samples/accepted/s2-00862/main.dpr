program ExceptionHandlingWithInterface;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IDivider = interface
    function Divide(A, B: Integer): Integer;
  end;

  EDivideByZero = class(Exception)
  end;

  SafeDivider = class(TInterfacedObject, IDivider)
  public
    function Divide(A, B: Integer): Integer;
  end;

function SafeDivider.Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise EDivideByZero.Create('Division by zero')
  else
    Result := A div B;
end;

var
  divider: IDivider;
begin
  divider := SafeDivider.Create;
  try
    Writeln('10 / 2 = ', divider.Divide(10, 2));
    try
      Writeln('10 / 0 = ', divider.Divide(10, 0));
    except
      on E: EDivideByZero do
        Writeln('Error: ', E.Message);
    end;
  finally
    divider := nil;
  end;
end.
