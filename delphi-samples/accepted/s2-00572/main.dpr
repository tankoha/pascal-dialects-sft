program VendingMachineSimulator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TVendingMachine = class
  private
    FBalance: Integer;
  public
    procedure AddMoney(Amount: Integer);
    procedure Dispense;
  end;

{ TVendingMachine }

procedure TVendingMachine.AddMoney(Amount: Integer);
begin
  if Amount mod 5 = 0 then
  begin
    FBalance := FBalance + Amount;
    WriteLn('Money added: ', FBalance);
  end
  else
    WriteLn('Invalid amount');
end;

procedure TVendingMachine.Dispense;
begin
  if FBalance > 0 then
  begin
    WriteLn('Dispensing item');
    FBalance := 0;
  end
  else
    WriteLn('No money inserted');
end;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Machine.AddMoney(10);
    Machine.AddMoney(3);
    Machine.Dispense;
  finally
    Machine.Free;
  end;
end.
