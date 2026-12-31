program ProductTracker;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TProduct = record
    Name: string;
    Price: Double;
    Quantity: Integer;
  end;

var
  Products: TList<TProduct>;
  P: TProduct;
begin
  Products := TList<TProduct>.Create;
  try
    P.Name := 'Laptop'; P.Price := 999.99; P.Quantity := 10; Products.Add(P);
    P.Name := 'Mouse'; P.Price := 25.50; P.Quantity := 50; Products.Add(P);
    P.Name := 'Keyboard'; P.Price := 75.00; P.Quantity := 30; Products.Add(P);

    for var i := 0 to Products.Count - 1 do
    begin
      P := Products[i];
      Writeln('Product: ', P.Name, ', Price: ', P.Price:0:00, ', Quantity: ', P.Quantity);
    end;
  finally
    Products.Free;
  end;
end.
