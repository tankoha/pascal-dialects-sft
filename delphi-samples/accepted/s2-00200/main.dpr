program TestBankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BankAccount;

type
  TPrintBalance = reference to procedure(const Account: TBankAccount);

procedure PrintBalance(const Account: TBankAccount);
begin
  Writeln('Balance: ', Account.Balance:0:2);
end;

var
  Account1, Account2: TBankAccount;
  Print: TPrintBalance;
begin
  Account1 := TBankAccount.Create(100.0);
  Account2 := TBankAccount.Create(200.0);

  Account1.Deposit(50.0);
  Account2.Deposit(75.0);

  Print := PrintBalance;
  Print(Account1);
  Print(Account2);

  Account1.Free;
  Account2.Free;
end.
