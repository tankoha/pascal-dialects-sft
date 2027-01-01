program VendingMachineSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  EItemNotAvailableException = class(Exception);
  EInsufficientQuantityException = class(Exception);

  TProduct = record
    Name: string;
    Price: Double;
    constructor Create(Name: string; Price: Double);
  end;

  TVendingMachine<T> = class
  private
    FItems: TDictionary<string, T>;
    FQuantities: TDictionary<string, Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddItem(const Name: string; const Item: T; Quantity: Integer);
    procedure PurchaseItem(const Name: string; Quantity: Integer);
  end;

{ TProduct }

constructor TProduct.Create(Name: string; Price: Double);
begin
  Self.Name := Name;
  Self.Price := Price;
end;

{ TVendingMachine<T> }

constructor TVendingMachine<T>.Create;
begin
  FItems := TDictionary<string, T>.Create;
  FQuantities := TDictionary<string, Integer>.Create;
end;

destructor TVendingMachine<T>.Destroy;
begin
  FItems.Free;
  FQuantities.Free;
  inherited;
end;

procedure TVendingMachine<T>.AddItem(const Name: string; const Item: T; Quantity: Integer);
begin
  if FItems.ContainsKey(Name) then
    FItems[Name] := Item
  else
    FItems.Add(Name, Item);
  if FQuantities.ContainsKey(Name) then
    FQuantities[Name] := FQuantities[Name] + Quantity
  else
    FQuantities.Add(Name, Quantity);
end;

procedure TVendingMachine<T>.PurchaseItem(const Name: string; Quantity: Integer);
var
  AvailableQuantity: Integer;
begin
  if not FItems.ContainsKey(Name) then
    raise EItemNotAvailableException.Create('Item not available: ' + Name);
  AvailableQuantity := FQuantities[Name];
  if AvailableQuantity < Quantity then
    raise EInsufficientQuantityException.Create('Insufficient quantity for ' + Name);
  FQuantities[Name] := AvailableQuantity - Quantity;
  Writeln('Purchased ', Quantity, ' ', Name, '(s)');
end;

var
  Machine: TVendingMachine<TProduct>;
begin
  Machine := TVendingMachine<TProduct>.Create;
  try
    Machine.AddItem('Snickers', TProduct.Create('Snickers', 1.25), 10);
    Machine.AddItem('Coke', TProduct.Create('Coke', 0.99), 5);

    try
      Machine.PurchaseItem('Snickers', 2);
      Machine.PurchaseItem('Coke', 3);
      Machine.PurchaseItem('Coke', 3); // Should raise exception
    except
      on E: EItemNotAvailableException do
        Writeln('Error: ', E.Message);
      on E: EInsufficientQuantityException do
        Writeln('Error: ', E.Message);
    end;
  finally
    Machine.Free;
  end;
end.
