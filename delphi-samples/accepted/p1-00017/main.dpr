program ProductReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TProduct = record
    Name: string;
    Price: Double;
  end;

var
  Products: TList<TProduct>;
  P: TProduct;
begin
  Products := TList<TProduct>.Create;
  try
    P.Name := 'Product A'; P.Price := 10.5; Products.Add(P);
    P.Name := 'Product B'; P.Price := 20.3; Products.Add(P);
    P.Name := 'Product C'; P.Price := 15.7; Products.Add(P);

    Writeln('Product Report');
    Writeln('-------------');
    for P in Products do
      Writeln(P.Name, ': $', P.Price:0:2);
  finally
    Products.Free;
  end;
end.
