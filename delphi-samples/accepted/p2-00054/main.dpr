program OrderManagement;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TProduct = record
    Name: string;
    Price: Double;
  end;

  TOrder = record
    Products: TList<TProduct>;
    TotalPrice: Double;

    procedure CalculateTotal;
    procedure ApplyDiscount(DiscountPercent: Double);
  end;

procedure TOrder.CalculateTotal;
var
  Product: TProduct;
begin
  TotalPrice := 0;
  for Product in Products do
    TotalPrice := TotalPrice + Product.Price;
end;

procedure TOrder.ApplyDiscount(DiscountPercent: Double);
var
  DiscountAmount: Double;
begin
  if DiscountPercent < 0 then
    DiscountPercent := 0;
  DiscountAmount := TotalPrice * DiscountPercent / 100;
  TotalPrice := TotalPrice - DiscountAmount;
  if TotalPrice < 0 then
    TotalPrice := 0;
end;

var
  Order: TOrder;
  Product: TProduct;
begin
  Order.Products := TList<TProduct>.Create;
  try
    Product.Name := 'Laptop'; Product.Price := 1200; Order.Products.Add(Product);
    Product.Name := 'Mouse'; Product.Price := 25; Order.Products.Add(Product);
    Product.Name := 'Keyboard'; Product.Price := 75; Order.Products.Add(Product);

    Order.CalculateTotal;
    Writeln('Total price before discount: ', Order.TotalPrice:0:2);

    Order.ApplyDiscount(10);
    Writeln('Total price after 10% discount: ', Order.TotalPrice:0:2);
  finally
    Order.Products.Free;
  end;
end.
