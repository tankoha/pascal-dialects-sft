program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTransactionType = (ttDeposit, ttWithdrawal);

  TTransaction = record
    Type: TTransactionType;
    Amount: Integer;
  end;

var
  Balance: Integer;
  Transactions: array of TTransaction;
  TransactionCount: Integer;
  i: Integer;
begin
  Balance := 1000;
  SetLength(Transactions, 0);

  // Add transactions
  Transactions := Transactions + [TTransaction.Type(ttDeposit), Amount(500)];
  Balance := Balance + 500;
  Transactions := Transactions + [TTransaction.Type(ttWithdrawal), Amount(200)];
  Balance := Balance - 200;
  Transactions := Transactions + [TTransaction.Type(ttDeposit), Amount(1000)];
  Balance := Balance + 1000;

  // Print transaction history
  WriteLn('Transaction History:');
  for var i := 0 to High(Transactions) do
  begin
    case Transactions[i].Type of
      ttDeposit: Write('Deposit: ');
      ttWithdrawal: Write('Withdrawal: ');
    end;
    WriteLn(Transactions[i].Amount);
  end;

  WriteLn('Final Balance: ', Balance);
end.
