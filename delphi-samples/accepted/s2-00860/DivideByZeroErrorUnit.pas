unit DivideByZeroErrorUnit;

interface

uses
  System.SysUtils;

type
  DivideByZeroError = class(Exception)
  end;

  Calculator = class
  public
    function Divide(a, b: Integer): Integer;
  end;

implementation

{ Calculator }

function Calculator.Divide(a, b: Integer): Integer;
begin
  if b = 0 then
    raise DivideByZeroError.Create('Division by zero is not allowed.');
  Result := a div b;
end;

end.
