program Square;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ISquare = interface
    ['{783E04B1-5E8F-4E7F-981F-81D45F8E2F7D}']
    function Calculate(n: Integer): Integer;
  end;

  TSquare = class(TInterfacedObject, ISquare)
  public
    function Calculate(n: Integer): Integer;
  end;

function TSquare.Calculate(n: Integer): Integer;
begin
  if n < 0 then
    raise Exception.Create('Negative number not allowed');
  Result := n * n;
end;

var
  n: Integer;
  square: ISquare;
begin
  square := TSquare.Create;
  try
    n := 5;
    WriteLn('Square: ', square.Calculate(n));
  finally
    square := nil;
  end;
end.
