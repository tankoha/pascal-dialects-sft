program TestSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Simulation;

var
  Account: BankAccount;
begin
  Account := BankAccount.Create;
  try
    Account.Deposit(100);
    Account.Withdraw(30);
    WriteLn('Balance: ', Account.Balance);
  finally
    Account.Free;
  end;
end.
