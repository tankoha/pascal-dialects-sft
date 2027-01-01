program BankAccountSimulator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, System.Generics.Collections;

type
  TTransaction = record
    Amount: Double;
    Date: TDateTime;
  end;

  TBankAccount = record
    OwnerName: string;
    Balance: Double;
    Transactions: TList<TTransaction>;

    procedure PrintBalance;
    procedure ApplyTransaction(Amount: Double);
  end;

procedure TBankAccount.PrintBalance;
var
  Total: Double;
  T: TTransaction;
begin
  Total := Balance;
  for T in Transactions do
    Total += T.Amount;

  WriteLn('Balance for ', OwnerName, ': ', Total:0:2);
end;

procedure TBankAccount.ApplyTransaction(Amount: Double);
var
  NewTransaction: TTransaction;
begin
  if not Assigned(Transactions) then
    Transactions := TList<TTransaction>.Create;

  NewTransaction.Amount := Amount;
  NewTransaction.Date := Now;
  Transactions.Add(NewTransaction);
end;

var
  Account: TBankAccount;
begin
  Account.OwnerName := 'John Doe';
  Account.Balance := 1000.0;
  Account.Transactions := TList<TTransaction>.Create;
  try
    Account.ApplyTransaction(500.0);
    Account.ApplyTransaction(-200.0);

    Account.PrintBalance;
  finally
    Account.Transactions.Free;
  end;
end.
