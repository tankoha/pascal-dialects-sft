unit BankAccount;

interface

type
  TTransactionType = (ttDeposit, ttWithdrawal);
  TTransaction = record
    Kind: TTransactionType;
    Amount: Integer;
  end;

  TBankAccount = record
    Balance: Integer;
    procedure ProcessTransaction(const Transaction: TTransaction);
    function GetBalance: Integer;
  end;

implementation

procedure TBankAccount.ProcessTransaction(const Transaction: TTransaction);
begin
  if Transaction.Kind = ttDeposit then
    Balance := Balance + Transaction.Amount
  else if Transaction.Kind = ttWithdrawal then
    Balance := Balance - Transaction.Amount;
end;

function TBankAccount.GetBalance: Integer;
begin
  Result := Balance;
end;

end.
