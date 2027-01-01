program DiscountedPrices;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPriceEntry = record
    Original: Integer;
    Discounted: Integer;
  end;

var
  Prices: TList<TPriceEntry>;
  S: string;
  Price: Integer;
  P: TPriceEntry;
  Total: Integer;
begin
  Prices := TList<TPriceEntry>.Create;
  try
    while not Eof do
    begin
      ReadLn(S);
      if TryStrToInt(S, Price) then
      begin
        P.Original := Price;
        P.Discounted := Round(Price * 0.9);
        Prices.Add(P);
      end
      else
        Writeln('Invalid price: ', S);
    end;

    Total := 0;
    for var P in Prices do
      Total := Total + P.Discounted;

    Writeln('Total after discount: ', Total);
  finally
    Prices.Free;
  end;
end.
