program BankingSystem;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IAccount = interface
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function Balance: Integer;
  end;

  BankAccount = class(TInterfacedObject, IAccount)
  private
    FBalance: Integer;
  public
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function Balance: Integer;
  end;

  EInsufficientFunds = class(Exception)
  end;

{ BankAccount }

procedure BankAccount.Deposit(Amount: Integer);
begin
  if Amount <= 0 then
    raise Exception.Create('Deposit amount must be positive');
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Integer);
begin
  if Amount <= 0 then
    raise Exception.Create('Withdrawal amount must be positive');
  if FBalance < Amount then
    raise EInsufficientFunds.Create('Insufficient funds for withdrawal');
  FBalance := FBalance - Amount;
end;

function BankAccount.Balance: Integer;
begin
  Result := FBalance;
end;

var
  Account: IAccount;
begin
  Account := BankAccount.Create;
  try
    Account.Deposit(1000);
    Writeln('Initial balance: ', Account.Balance);

    try
      Account.Deposit(500);
      Writeln('After deposit: ', Account.Balance);
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;

    try
      Account.Withdraw(200);
      Writeln('After withdrawal: ', Account.Balance);
    except
      on E: EInsufficientFunds do
        Writeln('Error: ', E.Message);
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;

    try
      Account.Withdraw(2000);
      Writeln('After withdrawal: ', Account.Balance);
    except
      on E: EInsufficientFunds do
        Writeln('Error: ', E.Message);
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Account := nil;
  end;
end.
