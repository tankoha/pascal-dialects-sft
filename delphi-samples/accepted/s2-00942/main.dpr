program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = record
    AccountNumber: Integer;
    Name: string;
    Balance: Double;
  end;

var
  Accounts: TList<TAccount>;
  Account: TAccount;
  i: Integer;
  DepositAmount: Double;
begin
  Accounts := TList<TAccount>.Create;
  try
    // Initialize accounts
    Account.AccountNumber := 1001; Account.Name := 'Alice'; Account.Balance := 1000.00; Accounts.Add(Account);
    Account.AccountNumber := 1002; Account.Name := 'Bob'; Account.Balance := 500.00; Accounts.Add(Account);

    // Deposit into account 1001
    DepositAmount := 250.00;
    for i := 0 to Accounts.Count - 1 do
    begin
      if Accounts[i].AccountNumber = 1001 then
      begin
        Account := Accounts[i];
        Account.Balance := Account.Balance + DepositAmount;
        Accounts[i] := Account;
        Writeln('Account ', Accounts[i].AccountNumber, ' new balance: ', Accounts[i].Balance:0:2);
        Break;
      end;
    end;

    // Deposit into account 1002
    DepositAmount := 150.00;
    for i := 0 to Accounts.Count - 1 do
    begin
      if Accounts[i].AccountNumber = 1002 then
      begin
        Account := Accounts[i];
        Account.Balance := Account.Balance + DepositAmount;
        Accounts[i] := Account;
        Writeln('Account ', Accounts[i].AccountNumber, ' new balance: ', Accounts[i].Balance:0:2);
        Break;
      end;
    end;
  finally
    Accounts.Free;
  end;
end.
