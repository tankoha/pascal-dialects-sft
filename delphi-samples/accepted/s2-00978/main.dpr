program ReportGenerator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Name: string;
    Quantity: Integer;
    Price: Double;
    function Total: Double;
  end;

function TItem.Total: Double;
begin
  Result := Quantity * Price;
end;

var
  Items: TList<TItem>;
  Item: TItem;
  TotalSum: Double;
begin
  Items := TList<TItem>.Create;
  try
    Item.Name := 'Apple'; Item.Quantity := 10; Item.Price := 0.5; Items.Add(Item);
    Item.Name := 'Banana'; Item.Quantity := 5; Item.Price := 0.3; Items.Add(Item);
    Item.Name := 'Orange'; Item.Quantity := 8; Item.Price := 0.4; Items.Add(Item);

    Writeln('Item Report');
    Writeln('-----------');
    for Item in Items do
      Writeln(Item.Name, ' ', Item.Quantity, ' x ', Item.Price:0:2, ' = ', Item.Total:0:2);
    TotalSum := 0;
    for Item in Items do
      TotalSum := TotalSum + Item.Total;
    Writeln('-----------');
    Writeln('Total: ', TotalSum:0:2);
  finally
    Items.Free;
  end;
end.
