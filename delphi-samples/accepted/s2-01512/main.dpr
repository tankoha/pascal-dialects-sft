program PriceDiscount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPrice = record
    Original: Double;
    Discounted: Double;
    function ApplyDiscount(Discount: Double): Double;
  end;

function TPrice.ApplyDiscount(Discount: Double): Double;
begin
  Result := Original * (1 - Discount / 100);
end;

var
  Count: Integer;
  Prices: array of TPrice;
  i: Integer;
begin
  ReadLn(Count);
  SetLength(Prices, Count);
  for i := 0 to Count - 1 do
  begin
    ReadLn(Prices[i].Original);
    Prices[i].Discounted := Prices[i].ApplyDiscount(10);
  end;

  for i := 0 to Count - 1 do
    WriteLn(Format('%.2f', [Prices[i].Discounted]));
end.
