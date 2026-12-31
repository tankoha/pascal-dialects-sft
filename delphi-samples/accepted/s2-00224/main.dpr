program InvoiceReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TInvoiceItem = record
    Name: string;
    Quantity: Integer;
    UnitPrice: Double;
  end;

  TPrintItem = reference to procedure(const Item: TInvoiceItem);

  TInvoice = class
  private
    FItems: TList<TInvoiceItem>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddItem(const Name: string; Quantity: Integer; UnitPrice: Double);
    procedure PrintInvoice;
  end;

constructor TInvoice.Create;
begin
  FItems := TList<TInvoiceItem>.Create;
end;

destructor TInvoice.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TInvoice.AddItem(const Name: string; Quantity: Integer; UnitPrice: Double);
var
  Item: TInvoiceItem;
begin
  Item.Name := Name;
  Item.Quantity := Quantity;
  Item.UnitPrice := UnitPrice;
  FItems.Add(Item);
end;

procedure TInvoice.PrintInvoice;
var
  PrintItem: TPrintItem;
  Total: Double;
begin
  PrintItem := procedure(const Item: TInvoiceItem)
  begin
    Writeln(Format('%-15s %5d x %6.2f = %8.2f', [
      Item.Name,
      Item.Quantity,
      Item.UnitPrice,
      Item.Quantity * Item.UnitPrice
    ]));
  end;

  Total := 0;
  for var Item in FItems do
  begin
    PrintItem(Item);
    Total := Total + (Item.Quantity * Item.UnitPrice);
  end;

  Writeln('------------------------------');
  Writeln(Format('Total: %16.2f', [Total]));
end;

var
  Invoice: TInvoice;
begin
  Invoice := TInvoice.Create;
  try
    Invoice.AddItem('Widget', 2, 15.99);
    Invoice.AddItem('Gadget', 3, 12.50);
    Invoice.AddItem('Doohickey', 1, 8.75);

    Invoice.PrintInvoice;
  finally
    Invoice.Free;
  end;
end.
