program BankTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BankAccount;

var
  Account: TBankAccount;
  Transactions: array of TTransaction;
  i: Integer;
begin
  Account.Balance := 0;
  SetLength(Transactions, 3);
  Transactions[0].Kind := ttDeposit; Transactions[0].Amount := 500;
  Transactions[1].Kind := ttDeposit; Transactions[1].Amount := 300;
  Transactions[2].Kind := ttWithdrawal; Transactions[2].Amount := 200;

  for var i := 0 to High(Transactions) do
    Account.ProcessTransaction(Transactions[i]);

  Writeln('Final balance: ', Account.GetBalance);
end.
