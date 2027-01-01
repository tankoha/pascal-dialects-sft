program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  BankAccount = class
  private
    FBalance: Integer;
  public
    constructor Create(InitialBalance: Integer);
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function Balance: Integer;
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
  FBalance := FBalance - Amount;
end;

function BankAccount.Balance: Integer;
begin
  Result := FBalance;
end;

var
  Accounts: TList<BankAccount>;
  Account: BankAccount;
begin
  Accounts := TList<BankAccount>.Create;
  try
    Accounts.Add(BankAccount.Create(100));
    Accounts.Add(BankAccount.Create(200));
    Accounts.Add(BankAccount.Create(300));

    for var i := 0 to Accounts.Count - 1 do
    begin
      Account := Accounts[i];
      try
        Account.Deposit(50);
        Account.Withdraw(30);
        Writeln(Account.Balance);
      finally
        Account.Free;
      end;
    end;
  finally
    Accounts.Free;
  end;
end.
