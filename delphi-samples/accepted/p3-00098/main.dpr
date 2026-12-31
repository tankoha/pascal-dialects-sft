program PrimeNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Number = class
  public
    Value: Integer;
    function ToString: string; virtual;
  end;

  Prime = class(Number)
  public
    function ToString: string; override;
  end;

function Number.ToString: string;
begin
  Result := IntToStr(Value);
end;

function Prime.ToString: string;
begin
  Result := IntToStr(Value) + ' is prime';
end;

var
  N: Number;
begin
  N := Number.Create;
  try
    N.Value := 42;
    Writeln(N.ToString);
  finally
    N.Free;
  end;

  N := Prime.Create;
  try
    N.Value := 7;
    Writeln(N.ToString);
  finally
    N.Free;
  end;
end.
