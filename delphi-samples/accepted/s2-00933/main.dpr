program PrimeSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Number = class
  public
    Value: Integer;
    constructor Create(AValue: Integer);
    function IsPrime: Boolean; virtual;
  end;

  Prime = class(Number)
  public
    function IsPrime: Boolean; override;
  end;

constructor Number.Create(AValue: Integer);
begin
  Value := AValue;
end;

function Number.IsPrime: Boolean;
var
  I: Integer;
begin
  if Value < 2 then
    Result := False
  else if Value = 2 then
    Result := True
  else if Value mod 2 = 0 then
    Result := False
  else
  begin
    Result := True;
    for I := 3 to Trunc(Sqrt(Value)) + 1 do
      if Value mod I = 0 then
      begin
        Result := False;
        Break;
      end;
  end;
end;

function Prime.IsPrime: Boolean;
begin
  Result := inherited IsPrime;
end;

var
  N: Number;
  Sum: Integer;
begin
  Sum := 0;
  for var I := 2 to 100 do
  begin
    N := Prime.Create(I);
    try
      if N.IsPrime then
        Sum := Sum + I;
    finally
      N.Free;
    end;
  end;
  Writeln(IntToStr(Sum));
end.
