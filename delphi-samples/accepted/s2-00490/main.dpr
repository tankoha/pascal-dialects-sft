program BankAccountDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IBankAccount = interface
  ['{716E5B2E-42F8-46D9-923D-3F5A5E8E1E1E}']
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    function GetBalance: Double;
  end;

  InsufficientFundsException = class(Exception)
  end;

  BankAccount = class(TInterfacedObject, IBankAccount)
  private
    FBalance: Double;
  public
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    function GetBalance: Double;
  end;

{ BankAccount }

procedure BankAccount.Deposit(Amount: Double);
begin
  if Amount <= 0 then
    raise Exception.Create('Deposit amount must be positive');
  FBalance := FBalance + Amount;
  Writeln('Deposited ', Amount:0:2, '. New balance: ', FBalance:0:2);
end;

procedure BankAccount.Withdraw(Amount: Double);
begin
  if Amount <= 0 then
    raise Exception.Create('Withdrawal amount must be positive');
  if Amount > FBalance then
    raise InsufficientFundsException.Create('Insufficient funds for withdrawal');
  FBalance := FBalance - Amount;
  Writeln('Withdrew ', Amount:0:2, '. New balance: ', FBalance:0:2);
end;

function BankAccount.GetBalance: Double;
begin
  Result := FBalance;
end;

var
  Account: IBankAccount;
begin
  Account := BankAccount.Create;
  try
    Account.Deposit(100.0);
    Account.Withdraw(30.0);
    Account.Withdraw(80.0);
  except
    on E: InsufficientFundsException do
      Writeln('Error: ', E.Message);
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
