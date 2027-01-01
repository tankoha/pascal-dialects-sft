program DiscountedPrices;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Count: Integer;
  Price, DiscountedPrice, Total: Double;
  i: Integer;
begin
  ReadLn(Count);
  Total := 0;
  for i := 0 to Count - 1 do
  begin
    ReadLn(Price);
    DiscountedPrice := Price * 0.9;
    Writeln('Discounted price: ', DiscountedPrice:0:2);
    Total := Total + DiscountedPrice;
  end;
  Writeln('Total: ', Total:0:2);
end.
