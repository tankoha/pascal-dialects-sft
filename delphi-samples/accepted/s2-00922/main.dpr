program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IBankAccount = interface
    procedure Deposit(amount: Integer);
    procedure Withdraw(amount: Integer);
    function Balance: Integer;
  end;

  BankAccount = class(TInterfacedObject, IBankAccount)
  private
    FBalance: Integer;
  public
    procedure Deposit(amount: Integer);
    procedure Withdraw(amount: Integer);
    function Balance: Integer;
  end;

  InsufficientFundsException = class(Exception)
  end;

{ BankAccount }

procedure BankAccount.Deposit(amount: Integer);
begin
  FBalance := FBalance + amount;
end;

procedure BankAccount.Withdraw(amount: Integer);
begin
  if FBalance < amount then
    raise InsufficientFundsException.Create('Insufficient funds');
  FBalance := FBalance - amount;
end;

function BankAccount.Balance: Integer;
begin
  Result := FBalance;
end;

var
  account: IBankAccount;
begin
  account := BankAccount.Create;
  try
    account.Deposit(100);
    Writeln('Balance after deposit: ', account.Balance);
    account.Withdraw(30);
    Writeln('Balance after withdrawal: ', account.Balance);
    account.Deposit(50);
    Writeln('Balance after deposit: ', account.Balance);
    account.Withdraw(150);
    Writeln('Balance after withdrawal: ', account.Balance);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
