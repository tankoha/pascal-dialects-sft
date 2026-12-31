program VendingMachineSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.TypInfo, System.Generics.Collections;

type
  TVendingItem = (viSoda, viChips, viCandy);
  TVendingItemPrice = record
    Item: TVendingItem;
    Price: Integer;
  end;

  TVendingMachine = class
  private
    FItems: TList<TVendingItemPrice>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddItem(Item: TVendingItem; Price: Integer);
    procedure PrintItems;
    function Dispense(InsertedCoins: TList<Integer>): TList<Integer>;
  end;

{ TVendingMachine }

constructor TVendingMachine.Create;
begin
  FItems := TList<TVendingItemPrice>.Create;
end;

destructor TVendingMachine.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TVendingMachine.AddItem(Item: TVendingItem; Price: Integer);
var
  NewItem: TVendingItemPrice;
begin
  NewItem.Item := Item;
  NewItem.Price := Price;
  FItems.Add(NewItem);
end;

procedure TVendingMachine.PrintItems;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    Writeln(Format('Item: %s, Price: %d cents',
      [GetEnumName(TypeInfo(TVendingItem), Ord(FItems[I].Item)), FItems[I].Price]));
end;

function TVendingMachine.Dispense(InsertedCoins: TList<Integer>): TList<Integer>;
var
  Total: Integer;
  I: Integer;
  DispensedItem: TVendingItem;
begin
  Total := 0;
  for I := 0 to InsertedCoins.Count - 1 do
    Total := Total + InsertedCoins[I];

  DispensedItem := viSoda;
  for I := 0 to FItems.Count - 1 do
  begin
    if FItems[I].Price <= Total then
    begin
      DispensedItem := FItems[I].Item;
      Total := Total - FItems[I].Price;
      Break;
    end;
  end;

  Writeln(Format('Dispensed: %s', [GetEnumName(TypeInfo(TVendingItem), Ord(DispensedItem))]));

  Result := TList<Integer>.Create;
  try
    if Total > 0 then
      Result.Add(Total);
  finally
    if Result.Count = 0 then
      Result.Free;
  end;
end;

var
  Machine: TVendingMachine;
  Coins: TList<Integer>;
begin
  Machine := TVendingMachine.Create;
  Coins := TList<Integer>.Create;
  try
    Machine.AddItem(viSoda, 120);
    Machine.AddItem(viChips, 80);
    Machine.AddItem(viCandy, 60);
    Machine.PrintItems;

    Coins.Add(200);
    Coins.Add(50);
    var Change := Machine.Dispense(Coins);
    try
      if Assigned(Change) then
        Writeln(Format('Change: %d cents', [Change[0]]))
      else
        Writeln('No change');
    finally
      Change.Free;
    end;
  finally
    Machine.Free;
    Coins.Free;
  end;
end.
