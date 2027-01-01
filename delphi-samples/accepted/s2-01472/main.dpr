program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TTransactionType = (ttDeposit, ttWithdrawal);

  TTransaction = record
    FType: TTransactionType;
    FAmount: Double;
  end;

  TBankAccount = class
  private
    FBalance: Double;
  public
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    property Balance: Double read FBalance;
  end;

{ TBankAccount }

procedure TBankAccount.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure TBankAccount.Withdraw(Amount: Double);
begin
  if Amount > FBalance then
    raise Exception.Create('Insufficient funds');
  FBalance := FBalance - Amount;
end;

var
  Account: TBankAccount;
  Transactions: TList<TTransaction>;
  Tr: TTransaction;
begin
  Account := TBankAccount.Create;
  try
    Transactions := TList<TTransaction>.Create;
    try
      Tr.FType := ttDeposit; Tr.FAmount := 1000.0; Transactions.Add(Tr);
      Tr.FType := ttWithdrawal; Tr.FAmount := 500.0; Transactions.Add(Tr);
      Tr.FType := ttDeposit; Tr.FAmount := 200.0; Transactions.Add(Tr);
      Tr.FType := ttWithdrawal; Tr.FAmount := 300.0; Transactions.Add(Tr);

      for Tr in Transactions do
      begin
        case Tr.FType of
          ttDeposit: Account.Deposit(Tr.FAmount);
          ttWithdrawal: Account.Withdraw(Tr.FAmount);
        end;
        Writeln('Balance after transaction: ', Account.Balance:0:2);
      end;
    finally
      Transactions.Free;
    end;
  finally
    Account.Free;
  end;
end.
