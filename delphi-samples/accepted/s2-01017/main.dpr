program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Account = class
  private
    FBalance: Double;
  protected
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
  public
    constructor Create(InitialBalance: Double);
    function Balance: Double;
    procedure PrintBalance;
  end;

  SavingsAccount = class(Account)
  private
    FInterestRate: Double;
  public
    constructor Create(InitialBalance: Double; InterestRate: Double);
    procedure AddInterest;
  end;

constructor Account.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

function Account.Balance: Double;
begin
  Result := FBalance;
end;

procedure Account.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure Account.Withdraw(Amount: Double);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount
  else
    Writeln('Error: Insufficient funds');
end;

procedure Account.PrintBalance;
begin
  Writeln('Balance: ', FBalance:0:2);
end;

constructor SavingsAccount.Create(InitialBalance: Double; InterestRate: Double);
begin
  inherited Create(InitialBalance);
  FInterestRate := InterestRate;
end;

procedure SavingsAccount.AddInterest;
begin
  Deposit(Balance * FInterestRate);
end;

var
  Savings: SavingsAccount;
begin
  Savings := SavingsAccount.Create(1000.0, 0.05);
  try
    Savings.Deposit(500.0);
    Savings.Withdraw(200.0);
    Savings.PrintBalance;
    Savings.AddInterest;
    Savings.PrintBalance;
  finally
    Savings.Free;
  end;
end.
