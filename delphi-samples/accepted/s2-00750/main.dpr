program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TBankAccount = record
    Holder: string;
    Balance: Double;
    Transactions: TList<string>;

    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
  end;

{ TBankAccount }

procedure TBankAccount.Deposit(Amount: Double);
begin
  Balance := Balance + Amount;
  Transactions.Add(Format('Deposited: $%.2f', [Amount]));
end;

procedure TBankAccount.Withdraw(Amount: Double);
begin
  if Amount > Balance then
    raise Exception.Create('Insufficient funds')
  else
  begin
    Balance := Balance - Amount;
    Transactions.Add(Format('Withdrew: $%.2f', [Amount]));
  end;
end;

var
  Account: TBankAccount;
begin
  Account.Holder := 'John Doe';
  Account.Balance := 1000.0;
  Account.Transactions := TList<string>.Create;
  try
    Account.Deposit(500.0);
    Account.Withdraw(200.0);
    Account.Deposit(100.0);

    Writeln('Account Holder: ', Account.Holder);
    Writeln('Current Balance: $', Account.Balance:0:2);
    Writeln('Transactions:');
    for var Transaction in Account.Transactions do
      Writeln('  ', Transaction);
  finally
    Account.Transactions.Free;
  end;
end.
