program ProductList;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TProduct = record
    Name: string;
    Price: Integer;
    Stock: Integer;
  end;

var
  Products: TList<TProduct>;
  P: TProduct;
begin
  Products := TList<TProduct>.Create;
  try
    P.Name := 'Apple'; P.Price := 120; P.Stock := 50; Products.Add(P);
    P.Name := 'Banana'; P.Price := 80; P.Stock := 30; Products.Add(P);
    P.Name := 'Orange'; P.Price := 150; P.Stock := 20; Products.Add(P);

    for P in Products do
      WriteLn('Name: ', P.Name, ', Price: ', P.Price, ', Stock: ', P.Stock);
  finally
    Products.Free;
  end;
end.
