program BankAccount;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTransaction = record
    Amount: Double;
    procedure Print;
  end;

procedure TTransaction.Print;
begin
  WriteLn('Processed transaction: ', Amount:0:2);
end;

var
  Count: Integer;
  Balance: Double;
  T: TTransaction;
begin
  ReadLn(Count);
  Balance := 0.0;
  for var i := 1 to Count do
  begin
    ReadLn(T.Amount);
    Balance := Balance + T.Amount;
    T.Print;
  end;
  WriteLn('Final balance: ', Balance:0:2);
end.
