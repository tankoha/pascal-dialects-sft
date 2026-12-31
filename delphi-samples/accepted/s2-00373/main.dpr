program VendingMachineSimulator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Product = record
    Name: string;
    Price: Double;
  end;

  VendingMachine = class
  private
    FProducts: TList<Product>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddProduct(const AName: string; APrice: Double);
    procedure DisplayProducts;
    function PurchaseProduct(const AName: string): string;
  end;

{ VendingMachine }

constructor VendingMachine.Create;
begin
  FProducts := TList<Product>.Create;
end;

destructor VendingMachine.Destroy;
begin
  FProducts.Free;
  inherited;
end;

procedure VendingMachine.AddProduct(const AName: string; APrice: Double);
var
  P: Product;
begin
  P.Name := AName;
  P.Price := APrice;
  FProducts.Add(P);
end;

procedure VendingMachine.DisplayProducts;
var
  P: Product;
begin
  Writeln('Available Products:');
  for var i := 0 to FProducts.Count - 1 do
  begin
    P := FProducts[i];
    Writeln(' - ', P.Name, ': $', Format('%.2f', [P.Price]));
  end;
end;

function VendingMachine.PurchaseProduct(const AName: string): string;
var
  P: Product;
begin
  for var i := 0 to FProducts.Count - 1 do
  begin
    P := FProducts[i];
    if P.Name = AName then
    begin
      Result := 'Purchased ' + AName + ' for $' + Format('%.2f', [P.Price]);
      Exit;
    end;
  end;
  Result := 'Product ' + AName + ' not available';
end;

var
  Machine: VendingMachine;
begin
  Machine := VendingMachine.Create;
  try
    Machine.AddProduct('Soda', 1.50);
    Machine.AddProduct('Chips', 1.25);
    Machine.AddProduct('Candy', 0.75);

    Machine.DisplayProducts;
    Writeln;
    Writeln(Machine.PurchaseProduct('Chips'));
    Writeln(Machine.PurchaseProduct('Cookie'));
  finally
    Machine.Free;
  end;
end.
