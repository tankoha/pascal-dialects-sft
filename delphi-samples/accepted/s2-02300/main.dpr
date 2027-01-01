program TestVendingMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, VendingMachineUnit;

var
  Machine: TVendingMachine;
begin
  Machine := TVendingMachine.Create;
  try
    Writeln('Initial state: ', Machine.State);
    Machine.InsertCoin;
    Writeln('After inserting coin: ', Machine.State);
    Machine.SelectProduct;
    Writeln('After selecting product: ', Machine.State);
    Machine.Dispense;
    Writeln('After dispensing: ', Machine.State);
  finally
    Machine.Free;
  end;
end.
