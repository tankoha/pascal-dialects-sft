program SumOfSquares;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Number = class
  public
    Value: Integer;
    constructor Create(AValue: Integer);
    function Square: Integer;
  end;

{ Number }

constructor Number.Create(AValue: Integer);
begin
  Value := AValue;
end;

function Number.Square: Integer;
begin
  Result := Value * Value;
end;

var
  Sum: Integer;
  I: Integer;
  Num: Number;
begin
  Sum := 0;
  for var I := 1 to 10 do
  begin
    Num := Number.Create(I);
    try
      Sum := Sum + Num.Square;
    finally
      Num.Free;
    end;
  end;
  WriteLn(Sum);
end.
