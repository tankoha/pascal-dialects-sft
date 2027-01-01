program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TTransaction = record
    Amount: Double;
    Description: string;
  end;

  TAccount = record
    HolderName: string;
    Balance: Double;
    Transactions: TList<TTransaction>;
    procedure Deposit(Amount: Double; Description: string);
    function Withdraw(Amount: Double; Description: string): Boolean;
    procedure PrintStatement;
  end;

procedure TAccount.Deposit(Amount: Double; Description: string);
var
  Transaction: TTransaction;
begin
  if Amount > 0 then
  begin
    Balance := Balance + Amount;
    Transaction.Amount := Amount;
    Transaction.Description := Description;
    Transactions.Add(Transaction);
  end;
end;

function TAccount.Withdraw(Amount: Double; Description: string): Boolean;
var
  Transaction: TTransaction;
begin
  Result := (Amount > 0) and (Balance >= Amount);
  if Result then
  begin
    Balance := Balance - Amount;
    Transaction.Amount := -Amount;
    Transaction.Description := Description;
    Transactions.Add(Transaction);
  end;
end;

procedure TAccount.PrintStatement;
var
  Transaction: TTransaction;
begin
  Writeln('Account Statement for ', HolderName);
  Writeln('Balance: ', Balance:0:2);
  Writeln('Transactions:');
  for Transaction in Transactions do
    Writeln('  ', Transaction.Description, ': ', Transaction.Amount:0:2);
end;

var
  Account: TAccount;
begin
  Account.HolderName := 'John Doe';
  Account.Balance := 1000.0;
  Account.Transactions := TList<TTransaction>.Create;
  try
    Account.Deposit(200.0, 'Salary');
    Account.Withdraw(50.0, 'Grocery');
    Account.Deposit(300.0, 'Bonus');
    Account.Withdraw(200.0, 'Rent');
    Account.PrintStatement;
  finally
    Account.Transactions.Free;
  end;
end.
