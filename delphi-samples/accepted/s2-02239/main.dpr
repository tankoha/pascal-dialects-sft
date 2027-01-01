program TestBankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BankAccount;

var
  Account: TBankAccount;
begin
  Account := TBankAccount.Create;
  try
    Account.Deposit(1000);
    Account.Deposit(500);
    Account.Withdraw(200);
    Writeln(Account.GetStatus);
  finally
    Account.Free;
  end;
end.
