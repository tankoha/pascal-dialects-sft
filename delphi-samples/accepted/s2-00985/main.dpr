program BankAccountSystem;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = class
  private
    FOwner: string;
    FBalance: Integer;
  public
    property Owner: string read FOwner write FOwner;
    property Balance: Integer read FBalance write FBalance;

    constructor Create(Owner: string; Balance: Integer);
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
  end;

{ TAccount }

constructor TAccount.Create(Owner: string; Balance: Integer);
begin
  FOwner := Owner;
  FBalance := Balance;
end;

procedure TAccount.Deposit(Amount: Integer);
begin
  FBalance := FBalance + Amount;
end;

procedure TAccount.Withdraw(Amount: Integer);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount
  else
    Writeln('Error: Insufficient funds for account ', FOwner);
end;

var
  Accounts: TList<TAccount>;
  Account: TAccount;
begin
  Accounts := TList<TAccount>.Create;
  try
    Accounts.Add(TAccount.Create('Alice', 1000));
    Accounts.Add(TAccount.Create('Bob', 500));
    Accounts.Add(TAccount.Create('Charlie', 2000));

    for var i := 0 to Accounts.Count - 1 do
    begin
      Account := Accounts[i];
      try
        Writeln('Owner: ', Account.Owner, ', Balance: ', Account.Balance);
      finally
        Account.Free;
      end;
    end;
  finally
    Accounts.Free;
  end;
end.
