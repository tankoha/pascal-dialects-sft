program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  BankAccount = class
  private
    FName: string;
    FBalance: Double;
  public
    property Name: string read FName write FName;
    property Balance: Double read FBalance write FBalance;
    constructor Create(Name: string; InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
  end;

{ BankAccount }

constructor BankAccount.Create(Name: string; InitialBalance: Double);
begin
  FName := Name;
  FBalance := InitialBalance;
end;

procedure BankAccount.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Double);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount
  else
    Writeln('Error: Insufficient funds for account ', FName);
end;

var
  Accounts: TObjectList<BankAccount>;
  Account: BankAccount;
begin
  Accounts := TObjectList<BankAccount>.Create(True);
  try
    Accounts.Add(BankAccount.Create('Alice', 1000.0));
    Accounts.Add(BankAccount.Create('Bob', 500.0));
    Accounts.Add(BankAccount.Create('Charlie', 2000.0));

    for Account in Accounts do
    begin
      Account.Deposit(100.0);
      Account.Withdraw(50.0);
    end;

    for Account in Accounts do
      Writeln(Account.Name, ': $', Account.Balance.ToString('#.##'));
  finally
    Accounts.Free;
  end;
end.
