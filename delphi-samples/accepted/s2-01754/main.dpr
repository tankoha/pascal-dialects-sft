program BankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Account = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    procedure ApplyOverdraftFee;
    function GetBalance: Double;
  end;

{ Account }

constructor Account.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure Account.Deposit(Amount: Double);
begin
  if Amount > 0 then
    FBalance := FBalance + Amount;
end;

procedure Account.Withdraw(Amount: Double);
begin
  if Amount > 0 then
    FBalance := FBalance - Amount;
  ApplyOverdraftFee;
end;

procedure Account.ApplyOverdraftFee;
begin
  if FBalance < 0 then
    FBalance := FBalance - 10.0;
end;

function Account.GetBalance: Double;
begin
  Result := FBalance;
end;

var
  MyAccount: Account;
begin
  MyAccount := Account.Create(100.0);
  MyAccount.Deposit(50.0);
  Writeln('Balance after deposit: ', MyAccount.GetBalance:0:2);
  MyAccount.Withdraw(30.0);
  Writeln('Balance after withdrawal: ', MyAccount.GetBalance:0:2);
  MyAccount.Withdraw(200.0);
  Writeln('Balance after overdraft: ', MyAccount.GetBalance:0:2);
  MyAccount.Free;
end.
