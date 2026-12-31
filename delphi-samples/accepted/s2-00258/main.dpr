program BankAccount;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = record
    Owner: string;
    Balance: Double;
    procedure Deposit(amount: Double);
    procedure Withdraw(amount: Double);
  end;

  TTransaction = record
    Amount: Double;
    TransType: string; // 'Deposit' or 'Withdrawal'
  end;

var
  Account: TAccount;
  Transactions: TList<TTransaction>;
  T: TTransaction;

procedure TAccount.Deposit(amount: Double);
begin
  if amount > 0 then
  begin
    Balance := Balance + amount;
    T.Amount := amount;
    T.TransType := 'Deposit';
    Transactions.Add(T);
  end;
end;

procedure TAccount.Withdraw(amount: Double);
begin
  if (amount > 0) and (amount <= Balance) then
  begin
    Balance := Balance - amount;
    T.Amount := amount;
    T.TransType := 'Withdrawal';
    Transactions.Add(T);
  end;
end;

begin
  Account.Owner := 'Alice';
  Account.Balance := 1000.0;
  Transactions := TList<TTransaction>.Create;
  try
    Account.Deposit(500.0);
    Account.Withdraw(200.0);
    Account.Deposit(300.0);
    Account.Withdraw(100.0);

    Writeln('Account Owner: ', Account.Owner);
    Writeln('Final Balance: ', Account.Balance:0:2);
    Writeln('Transactions:');
    for T in Transactions do
      Writeln(T.TransType, ' of ', T.Amount:0:2);
  finally
    Transactions.Free;
  end;
end.
