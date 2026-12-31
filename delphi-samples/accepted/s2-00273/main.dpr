program VendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TVendingMachineState = (vmIdle, vmHasMoney, vmDispensing);
  TVendingMachine = class
  private
    FState: TVendingMachineState;
    procedure InsertMoney;
    procedure SelectProduct;
    procedure Cancel;
  public
    constructor Create;
    procedure ProcessCommand(const Command: string);
    function GetStateName: string;
  end;

constructor TVendingMachine.Create;
begin
  FState := vmIdle;
end;

procedure TVendingMachine.InsertMoney;
begin
  if FState = vmIdle then
    FState := vmHasMoney;
end;

procedure TVendingMachine.SelectProduct;
begin
  if FState = vmHasMoney then
  begin
    FState := vmDispensing;
    Writeln('Dispensing product');
    FState := vmIdle;
  end;
end;

procedure TVendingMachine.Cancel;
begin
  if FState = vmHasMoney then
    FState := vmIdle;
end;

procedure TVendingMachine.ProcessCommand(const Command: string);
begin
  if Command = 'insert' then
    InsertMoney
  else if Command = 'select' then
    SelectProduct
  else if Command = 'cancel' then
    Cancel;
end;

function TVendingMachine.GetStateName: string;
begin
  case FState of
    vmIdle: Result := 'Idle';
    vmHasMoney: Result := 'HasMoney';
    vmDispensing: Result := 'Dispensing';
  end;
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.ProcessCommand('insert');
    Writeln(Machine.GetStateName);
    Machine.ProcessCommand('select');
    Writeln(Machine.GetStateName);
    Machine.ProcessCommand('cancel');
    Writeln(Machine.GetStateName);
    Machine.ProcessCommand('insert');
    Writeln(Machine.GetStateName);
  finally
    Machine.Free;
  end;
end.
