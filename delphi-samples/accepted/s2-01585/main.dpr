program BankAccountDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  EInsufficientFundsException = class(Exception);

  BankAccount = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    function Balance: Double;
  end;

{ BankAccount }

constructor BankAccount.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure BankAccount.Deposit(Amount: Double);
begin
  if Amount <= 0 then
    raise Exception.Create('Deposit amount must be positive');
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Double);
begin
  if Amount <= 0 then
    raise Exception.Create('Withdrawal amount must be positive');
  if Amount > FBalance then
    raise EInsufficientFundsException.Create('Insufficient funds for withdrawal');
  FBalance := FBalance - Amount;
end;

function BankAccount.Balance: Double;
begin
  Result := FBalance;
end;

var
  Account: BankAccount;
begin
  Account := BankAccount.Create(100.0);
  try
    Account.Deposit(50.0);
    try
      Account.Withdraw(200.0);
    except
      on E: EInsufficientFundsException do
        Writeln('Error: ', E.Message);
    end;
    Account.Withdraw(75.0);
    Writeln('Remaining balance: ', Account.Balance:0:2);
  finally
    Account.Free;
  end;
end.
