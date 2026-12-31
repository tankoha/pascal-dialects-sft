program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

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
    constructor Create(initialBalance: Integer);
    procedure Deposit(amount: Integer);
    procedure Withdraw(amount: Integer);
    function Balance: Integer;
  end;

{ BankAccount }

constructor BankAccount.Create(initialBalance: Integer);
begin
  FBalance := initialBalance;
end;

procedure BankAccount.Deposit(amount: Integer);
begin
  FBalance := FBalance + amount;
end;

procedure BankAccount.Withdraw(amount: Integer);
begin
  FBalance := FBalance - amount;
end;

function BankAccount.Balance: Integer;
begin
  Result := FBalance;
end;

var
  Account: IBankAccount;
begin
  Account := BankAccount.Create(1000);
  try
    Account.Deposit(500);
    Writeln('Balance after deposit: ', Account.Balance);

    Account.Withdraw(200);
    Writeln('Balance after withdrawal: ', Account.Balance);

    Account.Deposit(300);
    Writeln('Balance after deposit: ', Account.Balance);

    Account.Withdraw(100);
    Writeln('Balance after withdrawal: ', Account.Balance);
  finally
    Account := nil;
  end;
end.
