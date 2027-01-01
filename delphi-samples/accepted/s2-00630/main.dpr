program DiscountedPrices;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPrice = record
    Original, Discounted: Double;
  end;

var
  Prices: TList<TPrice>;
  P: TPrice;
begin
  Prices := TList<TPrice>.Create;
  try
    while not Eof do
    begin
      ReadLn(P.Original);
      P.Discounted := P.Original * 0.9;
      Prices.Add(P);
    end;

    for var Price in Prices do
      WriteLn(Price.Discounted:0:2);
  finally
    Prices.Free;
  end;
end.
