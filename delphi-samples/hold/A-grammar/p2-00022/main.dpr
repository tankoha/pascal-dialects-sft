program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IVendingState = interface
    procedure InsertMoney;
    procedure SelectItem;
    procedure Dispense;
  end;

  IdleState = class(TInterfacedObject, IVendingState)
  private
    FOwner: VendingMachine;
  public
    constructor Create(Owner: VendingMachine);
    procedure InsertMoney;
    procedure SelectItem;
    procedure Dispense;
  end;

  WaitingForMoneyState = class(TInterfacedObject, IVendingState)
  private
    FOwner: VendingMachine;
  public
    constructor Create(Owner: VendingMachine);
    procedure InsertMoney;
    procedure SelectItem;
    procedure Dispense;
  end;

  WaitingForSelectionState = class(TInterfacedObject, IVendingState)
  private
    FOwner: VendingMachine;
  public
    constructor Create(Owner: VendingMachine);
    procedure InsertMoney;
    procedure SelectItem;
    procedure Dispense;
  end;

  DispensingState = class(TInterfacedObject, IVendingState)
  private
    FOwner: VendingMachine;
  public
    constructor Create(Owner: VendingMachine);
    procedure InsertMoney;
    procedure SelectItem;
    procedure Dispense;
  end;

  VendingMachine = class
  private
    FState: IVendingState;
  public
    constructor Create;
    destructor Destroy; override;
    procedure InsertMoney;
    procedure SelectItem;
    procedure Dispense;
  end;

{ IdleState }

constructor IdleState.Create(Owner: VendingMachine);
begin
  FOwner := Owner;
end;

procedure IdleState.InsertMoney;
begin
  Writeln('State: WaitingForMoney');
  FOwner.FState := WaitingForMoneyState.Create(FOwner);
end;

procedure IdleState.SelectItem;
begin
  raise Exception.Create('Cannot select item in Idle state');
end;

procedure IdleState.Dispense;
begin
  raise Exception.Create('Cannot dispense in Idle state');
end;

{ WaitingForMoneyState }

constructor WaitingForMoneyState.Create(Owner: VendingMachine);
begin
  FOwner := Owner;
end;

procedure WaitingForMoneyState.InsertMoney;
begin
  Writeln('State: WaitingForSelection');
  FOwner.FState := WaitingForSelectionState.Create(FOwner);
end;

procedure WaitingForMoneyState.SelectItem;
begin
  raise Exception.Create('Please insert money first');
end;

procedure WaitingForMoneyState.Dispense;
begin
  raise Exception.Create('Please select an item first');
end;

{ WaitingForSelectionState }

constructor WaitingForSelectionState.Create(Owner: VendingMachine);
begin
  FOwner := Owner;
end;

procedure WaitingForSelectionState.InsertMoney;
begin
  raise Exception.Create('Money already inserted');
end;

procedure WaitingForSelectionState.SelectItem;
begin
  Writeln('State: Dispensing');
  FOwner.FState := DispensingState.Create(FOwner);
end;

procedure WaitingForSelectionState.Dispense;
begin
  raise Exception.Create('Please select an item first');
end;

{ DispensingState }

constructor DispensingState.Create(Owner: VendingMachine);
begin
  FOwner := Owner;
end;

procedure DispensingState.InsertMoney;
begin
  raise Exception.Create('Dispensing in progress');
end;

procedure DispensingState.SelectItem;
begin
  raise Exception.Create('Dispensing in progress');
end;

procedure DispensingState.Dispense;
begin
  Writeln('State: Idle');
  FOwner.FState := IdleState.Create(FOwner);
end;

{ VendingMachine }

constructor VendingMachine.Create;
begin
  FState := IdleState.Create(Self);
end;

destructor VendingMachine.Destroy;
begin
  FState := nil;
  inherited;
end;

procedure VendingMachine.InsertMoney;
begin
  try
    FState.InsertMoney;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end;

procedure VendingMachine.SelectItem;
begin
  try
    FState.SelectItem;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end;

procedure VendingMachine.Dispense;
begin
  try
    FState.Dispense;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end;

var
  machine: VendingMachine;
begin
  machine := VendingMachine.Create;
  try
    machine.InsertMoney;
    machine.InsertMoney;
    machine.SelectItem;
    machine.Dispense;
    machine.InsertMoney;
    machine.SelectItem;
    machine.Dispense;
  finally
    machine.Free;
  end;
end.
