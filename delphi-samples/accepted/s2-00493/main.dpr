program BankAccountSimulator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  BankAccount = class
  private
    FBalance: Integer;
  public
    constructor Create(InitialBalance: Integer);
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function GetBalance: Integer;
  end;

{ BankAccount }

constructor BankAccount.Create(InitialBalance: Integer);
begin
  FBalance := InitialBalance;
end;

procedure BankAccount.Deposit(Amount: Integer);
begin
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Integer);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount;
end;

function BankAccount.GetBalance: Integer;
begin
  Result := FBalance;
end;

var
  Accounts: TList<BankAccount>;
  Account: BankAccount;
begin
  Accounts := TList<BankAccount>.Create;
  try
    Account := BankAccount.Create(100);
    try
      Accounts.Add(Account);
      Account.Deposit(50);
      Writeln('Account 0 balance after deposit: ', Account.GetBalance);

      Account.Withdraw(30);
      Writeln('Account 0 balance after withdrawal: ', Account.GetBalance);
    finally
      Account.Free;
    end;

    Account := BankAccount.Create(100);
    try
      Accounts.Add(Account);
      Account.Deposit(20);
      Writeln('Account 1 balance after deposit: ', Account.GetBalance);

      Account.Withdraw(10);
      Writeln('Account 1 balance after withdrawal: ', Account.GetBalance);
    finally
      Account.Free;
    end;
  finally
    Accounts.Free;
  end;
end.
