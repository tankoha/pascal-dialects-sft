program BankSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Account = class
  private
    FName: string;
    FBalance: Double;
  public
    constructor Create(Name: string; InitialBalance: Double);
    property Name: string read FName write FName;
    property Balance: Double read FBalance;
  end;

  BankAccount = class(Account)
  public
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
  end;

{ Account }

constructor Account.Create(Name: string; InitialBalance: Double);
begin
  FName := Name;
  FBalance := InitialBalance;
end;

{ BankAccount }

procedure BankAccount.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Double);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount;
end;

var
  Account1, Account2: BankAccount;
begin
  Account1 := BankAccount.Create('Alice', 1000.0);
  Account2 := BankAccount.Create('Bob', 500.0);

  Writeln('Initial balances:');
  Writeln(Account1.Name, ': ', Format('%.2f', [Account1.Balance]));
  Writeln(Account2.Name, ': ', Format('%.2f', [Account2.Balance]));

  Account1.Deposit(200.0);
  Writeln('After Alice deposits 200:');
  Writeln(Account1.Name, ': ', Format('%.2f', [Account1.Balance]));

  Account2.Withdraw(100.0);
  Writeln('After Bob withdraws 100:');
  Writeln(Account2.Name, ': ', Format('%.2f', [Account2.Balance]));

  Account1.Withdraw(50.0);
  Writeln('After Alice withdraws 50:');
  Writeln(Account1.Name, ': ', Format('%.2f', [Account1.Balance]));

  Account2.Deposit(300.0);
  Writeln('After Bob deposits 300:');
  Writeln(Account2.Name, ': ', Format('%.2f', [Account2.Balance]));

  Account1.Free;
  Account2.Free;
end.
