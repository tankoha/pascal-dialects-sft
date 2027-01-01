program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IAccount = interface
    procedure Deposit(amount: Double);
    procedure Withdraw(amount: Double);
    function GetBalance: Double;
  end;

  SavingsAccount = class(TInterfacedObject, IAccount)
  private
    FBalance: Double;
    FWithdrawalFee: Double;
  public
    constructor Create(initialBalance: Double; withdrawalFee: Double);
    procedure Deposit(amount: Double);
    procedure Withdraw(amount: Double);
    function GetBalance: Double;
  end;

  CheckingAccount = class(TInterfacedObject, IAccount)
  private
    FBalance: Double;
    FOverdraftLimit: Double;
  public
    constructor Create(initialBalance: Double; overdraftLimit: Double);
    procedure Deposit(amount: Double);
    procedure Withdraw(amount: Double);
    function GetBalance: Double;
  end;

{ SavingsAccount }

constructor SavingsAccount.Create(initialBalance: Double; withdrawalFee: Double);
begin
  FBalance := initialBalance;
  FWithdrawalFee := withdrawalFee;
end;

procedure SavingsAccount.Deposit(amount: Double);
begin
  if amount <= 0 then
    raise Exception.Create('Deposit amount must be positive.');
  FBalance := FBalance + amount;
end;

procedure SavingsAccount.Withdraw(amount: Double);
begin
  if amount <= 0 then
    raise Exception.Create('Withdrawal amount must be positive.');
  if FBalance - amount - FWithdrawalFee < 0 then
    raise Exception.Create('Insufficient funds for withdrawal and fee.');
  FBalance := FBalance - amount - FWithdrawalFee;
end;

function SavingsAccount.GetBalance: Double;
begin
  Result := FBalance;
end;

{ CheckingAccount }

constructor CheckingAccount.Create(initialBalance: Double; overdraftLimit: Double);
begin
  FBalance := initialBalance;
  FOverdraftLimit := overdraftLimit;
end;

procedure CheckingAccount.Deposit(amount: Double);
begin
  if amount <= 0 then
    raise Exception.Create('Deposit amount must be positive.');
  FBalance := FBalance + amount;
end;

procedure CheckingAccount.Withdraw(amount: Double);
begin
  if amount <= 0 then
    raise Exception.Create('Withdrawal amount must be positive.');
  if FBalance - amount < -FOverdraftLimit then
    raise Exception.Create('Overdraft limit exceeded.');
  FBalance := FBalance - amount;
end;

function CheckingAccount.GetBalance: Double;
begin
  Result := FBalance;
end;

var
  savings: IAccount;
  checking: IAccount;
begin
  savings := SavingsAccount.Create(1000, 1.5);
  checking := CheckingAccount.Create(500, 200);

  try
    savings.Deposit(200);
    Writeln('Savings balance after deposit: ', savings.GetBalance:0:2);

    savings.Withdraw(300);
    Writeln('Savings balance after withdrawal: ', savings.GetBalance:0:2);

    checking.Deposit(100);
    Writeln('Checking balance after deposit: ', checking.GetBalance:0:2);

    checking.Withdraw(400);
    Writeln('Checking balance after withdrawal: ', checking.GetBalance:0:2);

    try
      savings.Withdraw(2000);
    except
      on E: Exception do
        Writeln('Error in savings account: ', E.Message);
    end;

    try
      checking.Withdraw(1000);
    except
      on E: Exception do
        Writeln('Error in checking account: ', E.Message);
    end;
  finally
    savings := nil;
    checking := nil;
  end;
end.
