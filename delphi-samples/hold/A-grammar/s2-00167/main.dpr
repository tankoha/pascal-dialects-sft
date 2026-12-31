program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TAccount = record
    Balance: Int64;
    procedure Deposit(Amount: Int64);
    procedure Withdraw(Amount: Int64): Int64;
  end;

procedure TAccount.Deposit(Amount: Int64);
begin
  Balance := Balance + Amount;
end;

procedure TAccount.Withdraw(Amount: Int64): Int64;
begin
  if Amount > Balance then
    raise Exception.Create('Insufficient funds')
  else
    Balance := Balance - Amount;
end;

var
  Account: TAccount;
begin
  Account.Balance := 1000;
  Account.Deposit(500);
  Account.Withdraw(200);
  WriteLn(Account.Balance);
end.
