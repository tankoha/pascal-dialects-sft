program BankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TAccount = record
    Balance: Integer;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
  end;

procedure TAccount.Deposit(Amount: Integer);
begin
  Balance := Balance + Amount;
end;

procedure TAccount.Withdraw(Amount: Integer);
begin
  Balance := Balance - Amount;
end;

var
  Account: TAccount;
begin
  Account.Balance := 1000;
  Account.Deposit(200);
  Account.Withdraw(50);
  Writeln('Final Balance: ', Account.Balance);
end.
