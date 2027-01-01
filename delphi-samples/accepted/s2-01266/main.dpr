program BankAccounts;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = record
    Name: string;
    Balance: Double;
    procedure Print;
  end;

procedure TAccount.Print;
begin
  WriteLn('Account holder: ', Name);
  WriteLn('Balance: $', Balance:0:2);
end;

var
  Accounts: TList<TAccount>;
  Account: TAccount;
begin
  Accounts := TList<TAccount>.Create;
  try
    Account.Name := 'Alice'; Account.Balance := 1000.50; Accounts.Add(Account);
    Account.Name := 'Bob'; Account.Balance := 500.75; Accounts.Add(Account);
    Account.Name := 'Charlie'; Account.Balance := 2000.00; Accounts.Add(Account);

    for Account in Accounts do
      Account.Print;
  finally
    Accounts.Free;
  end;
end.
