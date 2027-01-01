program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = record
    Number: Integer;
    Owner: string;
    Balance: Double;
  end;

var
  Accounts: TList<TAccount>;
  Account: TAccount;
begin
  Accounts := TList<TAccount>.Create;
  try
    Account.Number := 101;
    Account.Owner := 'Alice';
    Account.Balance := 1000.0;
    Accounts.Add(Account);

    Account.Number := 102;
    Account.Owner := 'Bob';
    Account.Balance := 2000.0;
    Accounts.Add(Account);

    Account.Number := 103;
    Account.Owner := 'Charlie';
    Account.Balance := 3000.0;
    Accounts.Add(Account);

    for var i := 0 to Accounts.Count - 1 do
    begin
      Account := Accounts[i];
      WriteLn(Format('Account %d: %s, Balance: $%.2f',
        [Account.Number, Account.Owner, Account.Balance]));
    end;
  finally
    Accounts.Free;
  end;
end.
