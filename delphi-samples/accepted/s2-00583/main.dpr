program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTransactionType = (ttWithdrawal, ttDeposit);
  TTransactionSet = set of TTransactionType;

var
  Balance: Integer;
  Transactions: array[1..5] of Char;
  T: TTransactionType;
  Amount: Integer;
begin
  Balance := 1000;
  Transactions := ['W', 'D', 'W', 'D', 'W'];

  for var I := Low(Transactions) to High(Transactions) do
  begin
    case Transactions[I] of
      'W': begin
        Amount := 100;
        if Balance >= Amount then
          Balance := Balance - Amount
        else
          Amount := 0;
        Writeln('Withdrawal of ', Amount, ': Balance = ', Balance);
      end;
      'D': begin
        Amount := 200;
        Balance := Balance + Amount;
        Writeln('Deposit of ', Amount, ': Balance = ', Balance);
      end;
    end;
  end;
end.
