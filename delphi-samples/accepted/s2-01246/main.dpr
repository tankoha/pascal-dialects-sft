program SafeDivision;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDivider = interface
    function Divide(A, B: Integer): Integer;
  end;

  DivisionByZeroError = class(Exception);

  SafeDivider = class(TInterfacedObject, IDivider)
  public
    function Divide(A, B: Integer): Integer;
  end;

{ SafeDivider }

function SafeDivider.Divide(A, B: Integer): Integer;
begin
  if B = 0 then
    raise DivisionByZeroError.Create('Cannot divide by zero');
  Result := A div B;
end;

var
  Divider: IDivider;
begin
  Divider := SafeDivider.Create;
  try
    try
      Writeln('10 / 2 = ', Divider.Divide(10, 2));
      Writeln('15 / 3 = ', Divider.Divide(15, 3));
      Writeln('7 / 0 = ', Divider.Divide(7, 0));
    except
      on E: DivisionByZeroError do
        Writeln('Error: ', E.Message);
    end;
  finally
    Divider := nil;
  end;
end.
