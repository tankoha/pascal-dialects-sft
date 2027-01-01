program BankingSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Account = class
  private
    FBalance: Double;
  protected
    procedure ApplyFee; virtual;
  public
    constructor Create;
    function Deposit(Amount: Double): Double; virtual;
    function Withdraw(Amount: Double): Double;
    function Balance: Double;
  end;

  CheckingAccount = class(Account)
  protected
    procedure ApplyFee; override;
  end;

  SavingsAccount = class(Account)
  protected
    procedure ApplyFee; override;
  end;

{ Account }

constructor Account.Create;
begin
  FBalance := 0;
end;

function Account.Deposit(Amount: Double): Double;
begin
  Result := FBalance;
  FBalance := FBalance + Amount;
  ApplyFee;
end;

function Account.Withdraw(Amount: Double): Double;
begin
  Result := FBalance;
  FBalance := FBalance - Amount;
end;

function Account.Balance: Double;
begin
  Result := FBalance;
end;

procedure Account.ApplyFee;
begin
  // Base class does nothing
end;

{ CheckingAccount }

procedure CheckingAccount.ApplyFee;
begin
  FBalance := FBalance - 5;
end;

{ SavingsAccount }

procedure SavingsAccount.ApplyFee;
begin
  FBalance := FBalance * 1.01;
end;

var
  Checking: CheckingAccount;
  Savings: SavingsAccount;
begin
  Checking := CheckingAccount.Create;
  Savings := SavingsAccount.Create;

  Checking.Deposit(1000);
  Savings.Deposit(1000);

  Checking.Withdraw(200);
  Savings.Withdraw(200);

  Writeln('Checking balance: $', Checking.Balance:0:2);
  Writeln('Savings balance: $', Savings.Balance:0:2);

  Checking.Free;
  Savings.Free;
end.
