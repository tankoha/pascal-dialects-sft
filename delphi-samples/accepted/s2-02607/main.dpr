program BankAccountTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BankAccountUnit;

var
  Account: BankAccount;
begin
  Account := BankAccount.Create;
  Account.OnBalanceChanged := procedure(Sender: TObject; NewBalance: Double)
    begin
      WriteLn('Balance changed to: ', NewBalance:0:2);
    end;
  try
    Account.Deposit(100.50);
    Account.Withdraw(30.25);
    Account.Deposit(25.75);
    Account.Withdraw(150.00); // This will not change the balance
    Account.Withdraw(50.00);
  finally
    Account.Free;
  end;
end.
