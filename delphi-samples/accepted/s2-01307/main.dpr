program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Name: string;
    Quantity: Integer;
  end;

var
  Inventory: TList<TItem>;
  Item: TItem;
  Selection: string;
begin
  Inventory := TList<TItem>.Create;
  try
    // Initialize inventory
    Item.Name := 'Coke'; Item.Quantity := 2; Inventory.Add(Item);
    Item.Name := 'Pepsi'; Item.Quantity := 1; Inventory.Add(Item);
    Item.Name := 'Water'; Item.Quantity := 3; Inventory.Add(Item);

    // Simulate user selections
    Selection := 'Coke';
    for var i := 0 to Inventory.Count - 1 do
      if Inventory[i].Name = Selection then
      begin
        Item := Inventory[i];
        Item.Quantity := Item.Quantity - 1;
        Inventory[i] := Item;
      end;

    Selection := 'Water';
    for var i := 0 to Inventory.Count - 1 do
      if Inventory[i].Name = Selection then
      begin
        Item := Inventory[i];
        Item.Quantity := Item.Quantity - 1;
        Inventory[i] := Item;
      end;

    // Print inventory
    for var i := 0 to Inventory.Count - 1 do
      Writeln(Inventory[i].Name, ': ', Inventory[i].Quantity);
  finally
    Inventory.Free;
  end;
end.
