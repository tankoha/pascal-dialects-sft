program VendingMachineDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TVendingMachine = class
  private
    FBalance: Integer;
  protected
    procedure InsertMoney(Amount: Integer);
    function SelectProduct(ProductID: Integer): Boolean;
    function Dispense: string; virtual;
  public
    constructor Create;
    destructor Destroy; override;
  end;

  TSnackMachine = class(TVendingMachine)
  public
    function Dispense: string; override;
  end;

{ TVendingMachine }

constructor TVendingMachine.Create;
begin
  FBalance := 0;
end;

destructor TVendingMachine.Destroy;
begin
  inherited Destroy;
end;

procedure TVendingMachine.InsertMoney(Amount: Integer);
begin
  FBalance := FBalance + Amount;
  WriteLn('Inserted $', Amount, '. Balance: $', FBalance);
end;

function TVendingMachine.SelectProduct(ProductID: Integer): Boolean;
begin
  Result := (ProductID = 1) and (FBalance >= 100);
  if Result then
    FBalance := FBalance - 100
  else
    WriteLn('Invalid product or insufficient balance.');
end;

function TVendingMachine.Dispense: string;
begin
  Result := 'Dispensed generic product';
end;

{ TSnackMachine }

function TSnackMachine.Dispense: string;
begin
  Result := 'Dispensed snack: Chips';
end;

var
  Machine: TSnackMachine;
begin
  Machine := TSnackMachine.Create;
  try
    Machine.InsertMoney(100);
    if Machine.SelectProduct(1) then
      WriteLn(Machine.Dispense);
  finally
    Machine.Free;
  end;
end.
