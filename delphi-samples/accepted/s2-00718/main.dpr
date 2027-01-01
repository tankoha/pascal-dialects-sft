program BankAccount;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  EInsufficientFunds = class(Exception)
  end;

  EInvalidAmount = class(Exception)
  end;

  IAccount = interface
    procedure Deposit(Amount: Integer);
    function Withdraw(Amount: Integer): Integer;
    function Balance: Integer;
  end;

  TAccount = class(TInterfacedObject, IAccount)
  private
    FBalance: Integer;
  public
    procedure Deposit(Amount: Integer);
    function Withdraw(Amount: Integer): Integer;
    function Balance: Integer;
  end;

{ TAccount }

procedure TAccount.Deposit(Amount: Integer);
begin
  if Amount <= 0 then
    raise EInvalidAmount.Create('Deposit amount must be positive');
  FBalance := FBalance + Amount;
end;

function TAccount.Withdraw(Amount: Integer): Integer;
begin
  if Amount <= 0 then
    raise EInvalidAmount.Create('Withdrawal amount must be positive');
  if Amount > FBalance then
    raise EInsufficientFunds.Create('Insufficient funds for withdrawal');
  FBalance := FBalance - Amount;
  Result := Amount;
end;

function TAccount.Balance: Integer;
begin
  Result := FBalance;
end;

var
  Account: IAccount;
begin
  Account := TAccount.Create;
  try
    Account.Deposit(100);
    Account.Deposit(50);
    Writeln('Balance after deposits: ', Account.Balance);
    Account.Withdraw(30);
    Writeln('Balance after withdrawal: ', Account.Balance);
    Account.Withdraw(200);
  except
    on E: EInsufficientFunds do
      Writeln('Error: ', E.Message);
    on E: EInvalidAmount do
      Writeln('Error: ', E.Message);
  end;
end.
