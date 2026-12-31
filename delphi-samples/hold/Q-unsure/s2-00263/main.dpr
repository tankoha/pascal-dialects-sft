program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TVendingMachine<T> = record
    Items: TDictionary<T, Integer>;
    procedure AddItem(Item: T; Quantity: Integer);
    function RemoveItem(Item: T; Quantity: Integer): Boolean;
    procedure DisplayInventory;
  end;

{ TVendingMachine<T> }

procedure TVendingMachine<T>.AddItem(Item: T; Quantity: Integer);
begin
  if Items.ContainsKey(Item) then
    Items[Item] := Items[Item] + Quantity
  else
    Items.Add(Item, Quantity);
end;

function TVendingMachine<T>.RemoveItem(Item: T; Quantity: Integer): Boolean;
begin
  if Items.ContainsKey(Item) and (Items[Item] >= Quantity) then
  begin
    Items[Item] := Items[Item] - Quantity;
    Result := True;
  end
  else
    Result := False;
end;

procedure TVendingMachine<T>.DisplayInventory;
var
  SortedItems: TList<T>;
  CurrentItem: T;
  Quantity: Integer;
begin
  SortedItems := TList<T>.Create;
  try
    for var Pair in Items do
      SortedItems.Add(Pair.Key);
    SortedItems.Sort;
    for var CurrentItem in SortedItems do
    begin
      Quantity := Items[CurrentItem];
      WriteLn(Quantity, ' x ', CurrentItem);
    end;
  finally
    SortedItems.Free;
  end;
end;

var
  Machine: TVendingMachine<string>;
begin
  Machine.Items := TDictionary<string, Integer>.Create;
  try
    Machine.AddItem('Coke', 5);
    Machine.AddItem('Pepsi', 3);
    Machine.AddItem('Water', 7);
    Machine.RemoveItem('Coke', 2);
    WriteLn('Current inventory:');
    Machine.DisplayInventory;
  finally
    Machine.Items.Free;
  end;
end.
