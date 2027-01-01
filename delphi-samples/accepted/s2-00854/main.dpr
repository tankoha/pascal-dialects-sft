program AccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Account = class
  private
    FBalance: Integer;
  public
    constructor Create(InitialBalance: Integer);
    procedure Deposit(Amount: Integer);
    function GetBalance: Integer;
  end;

  BankAccount = class(Account)
  public
    procedure Withdraw(Amount: Integer);
  end;

{ Account }

constructor Account.Create(InitialBalance: Integer);
begin
  FBalance := InitialBalance;
end;

procedure Account.Deposit(Amount: Integer);
begin
  FBalance := FBalance + Amount;
end;

function Account.GetBalance: Integer;
begin
  Result := FBalance;
end;

{ BankAccount }

procedure BankAccount.Withdraw(Amount: Integer);
begin
  FBalance := FBalance - Amount;
end;

var
  A: Account;
  B: BankAccount;
begin
  A := Account.Create(0);
  B := BankAccount.Create(0);
  try
    A.Deposit(100);
    B.Deposit(100);
    B.Withdraw(30);
    Writeln('Account balance: ', A.GetBalance);
    Writeln('BankAccount balance: ', B.GetBalance);
  finally
    A.Free;
    B.Free;
  end;
end.
