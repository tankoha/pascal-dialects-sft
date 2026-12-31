program BankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTransactionType = (ttDeposit, ttWithdrawal);

  TAccount = class
  private
    FBalance: Integer;
  public
    constructor Create(InitialBalance: Integer);
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function GetBalance: Integer;
    procedure ProcessTransaction(Amount: Integer; TransactionType: TTransactionType);
  end;

{ TAccount }

constructor TAccount.Create(InitialBalance: Integer);
begin
  FBalance := InitialBalance;
end;

procedure TAccount.Deposit(Amount: Integer);
begin
  ProcessTransaction(Amount, ttDeposit);
end;

procedure TAccount.Withdraw(Amount: Integer);
begin
  ProcessTransaction(Amount, ttWithdrawal);
end;

function TAccount.GetBalance: Integer;
begin
  Result := FBalance;
end;

procedure TAccount.ProcessTransaction(Amount: Integer; TransactionType: TTransactionType);
begin
  case TransactionType of
    ttDeposit:
      if Amount > 0 then
        FBalance := FBalance + Amount;
    ttWithdrawal:
      if (Amount > 0) and (FBalance >= Amount) then
        FBalance := FBalance - Amount;
  end;
  Writeln('Balance after transaction: ', GetBalance);
end;

var
  Account: TAccount;
begin
  Account := TAccount.Create(100);
  try
    Account.Deposit(50);
    Account.Withdraw(30);
    Account.Withdraw(200); // This should not reduce the balance below 0
    Writeln('Final balance: ', Account.GetBalance);
  finally
    Account.Free;
  end;
end.
