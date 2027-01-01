program TestBankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BankAccount;

var
  Account: TBankAccount;
begin
  Account := TBankAccount.Create('12345', 1000);
  try
    Account.ProcessTransaction(
      procedure
      begin
        Account.Balance := Account.Balance + 200;
      end);
    Account.ProcessTransaction(
      procedure
      begin
        Account.Balance := Account.Balance - 150;
      end);
    WriteLn('Final balance: ', Account.Balance);
  finally
    Account.Free;
  end;
end.
