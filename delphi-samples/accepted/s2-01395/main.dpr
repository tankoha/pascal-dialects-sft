program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IVendingMachineState = interface
    ['{00000000-0000-0000-0000-000000000000}']
    function GetName: string;
    function InsertCoin(Amount: Integer): IVendingMachineState;
    function Dispense: IVendingMachineState;
  end;

  TVendingMachine = class
  private
    FState: IVendingMachineState;
    FAmount: Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure InsertCoin(Amount: Integer);
    procedure Dispense;
  end;

  TIdleState = class(TInterfacedObject, IVendingMachineState)
  public
    function GetName: string;
    function InsertCoin(Amount: Integer): IVendingMachineState;
    function Dispense: IVendingMachineState;
  end;

  THasMoneyState = class(TInterfacedObject, IVendingMachineState)
  public
    function GetName: string;
    function InsertCoin(Amount: Integer): IVendingMachineState;
    function Dispense: IVendingMachineState;
  end;

  TDispensingState = class(TInterfacedObject, IVendingMachineState)
  public
    function GetName: string;
    function InsertCoin(Amount: Integer): IVendingMachineState;
    function Dispense: IVendingMachineState;
  end;

{ TVendingMachine }

constructor TVendingMachine.Create;
begin
  FState := TIdleState.Create;
  FAmount := 0;
end;

destructor TVendingMachine.Destroy;
begin
  FState := nil;
  inherited;
end;

procedure TVendingMachine.InsertCoin(Amount: Integer);
begin
  FAmount := FAmount + Amount;
  FState := FState.InsertCoin(Amount);
end;

procedure TVendingMachine.Dispense;
begin
  FState := FState.Dispense;
end;

{ TIdleState }

function TIdleState.GetName: string;
begin
  Result := 'Idle';
end;

function TIdleState.InsertCoin(Amount: Integer): IVendingMachineState;
begin
  Result := THasMoneyState.Create;
end;

function TIdleState.Dispense: IVendingMachineState;
begin
  Result := Self;
end;

{ THasMoneyState }

function THasMoneyState.GetName: string;
begin
  Result := 'HasMoney';
end;

function THasMoneyState.InsertCoin(Amount: Integer): IVendingMachineState;
begin
  Result := Self;
end;

function THasMoneyState.Dispense: IVendingMachineState;
begin
  Result := TDispensingState.Create;
end;

{ TDispensingState }

function TDispensingState.GetName: string;
begin
  Result := 'Dispensing';
end;

function TDispensingState.InsertCoin(Amount: Integer): IVendingMachineState;
begin
  Result := Self;
end;

function TDispensingState.Dispense: IVendingMachineState;
begin
  Result := TIdleState.Create;
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.InsertCoin(25);
    Writeln('State: ', Machine.FState.GetName, ', Amount: ', Machine.FAmount);
    Machine.InsertCoin(25);
    Writeln('State: ', Machine.FState.GetName, ', Amount: ', Machine.FAmount);
    Machine.Dispense;
    Writeln('State: ', Machine.FState.GetName, ', Amount: ', Machine.FAmount);
  finally
    Machine.Free;
  end;
end.
