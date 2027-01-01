program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  BankAccount = class
  private
    FAccountNumber: Integer;
    FBalance: Integer;
  public
    constructor Create(AccountNumber: Integer; InitialBalance: Integer);
    destructor Destroy; override;
    property AccountNumber: Integer read FAccountNumber;
    property Balance: Integer read FBalance;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
  end;

  Bank = class
  private
    FAccounts: TList<BankAccount>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddAccount(Account: BankAccount);
    procedure PrintBalances;
  end;

{ BankAccount }

constructor BankAccount.Create(AccountNumber: Integer; InitialBalance: Integer);
begin
  FAccountNumber := AccountNumber;
  FBalance := InitialBalance;
end;

destructor BankAccount.Destroy;
begin
  // No managed resources to free
end;

procedure BankAccount.Deposit(Amount: Integer);
begin
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Integer);
begin
  if FBalance >= Amount then
    FBalance := FBalance - Amount;
end;

{ Bank }

constructor Bank.Create;
begin
  FAccounts := TList<BankAccount>.Create;
end;

destructor Bank.Destroy;
begin
  FAccounts.Free;
  inherited;
end;

procedure Bank.AddAccount(Account: BankAccount);
begin
  FAccounts.Add(Account);
end;

procedure Bank.PrintBalances;
var
  Account: BankAccount;
begin
  for Account in FAccounts do
    WriteLn('Account ', Account.AccountNumber, ': ', Account.Balance, ' yen');
end;

var
  BankInstance: Bank;
  Account1, Account2: BankAccount;
begin
  BankInstance := Bank.Create;
  Account1 := BankAccount.Create(1, 1000);
  Account2 := BankAccount.Create(2, 500);
  try
    BankInstance.AddAccount(Account1);
    BankInstance.AddAccount(Account2);

    Account1.Withdraw(200);
    Account2.Deposit(300);

    BankInstance.PrintBalances;
  finally
    Account1.Free;
    Account2.Free;
    BankInstance.Free;
  end;
end.
