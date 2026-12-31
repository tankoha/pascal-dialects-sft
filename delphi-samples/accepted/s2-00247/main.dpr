program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTransactionType = (ttDeposit, ttWithdrawal);

  TTransaction = record
    fType: TTransactionType;
    fAmount: Integer;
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
  SetLength(Transactions, Length(Transactions) + 1);
  Transactions[High(Transactions)].fType := ttDeposit;
  Transactions[High(Transactions)].fAmount := 500;
  Balance := Balance + 500;

  SetLength(Transactions, Length(Transactions) + 1);
  Transactions[High(Transactions)].fType := ttWithdrawal;
  Transactions[High(Transactions)].fAmount := 200;
  Balance := Balance - 200;

  SetLength(Transactions, Length(Transactions) + 1);
  Transactions[High(Transactions)].fType := ttDeposit;
  Transactions[High(Transactions)].fAmount := 1000;
  Balance := Balance + 1000;

  // Print transaction history
  WriteLn('Transaction History:');
  for var i := 0 to High(Transactions) do
  begin
    case Transactions[i].fType of
      ttDeposit: Write('Deposit: ');
      ttWithdrawal: Write('Withdrawal: ');
    end;
    WriteLn(Transactions[i].fAmount);
  end;

  WriteLn('Final Balance: ', Balance);
end.
