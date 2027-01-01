program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TAccountBase = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    function Balance: Double;
  end;

  TAccount = class(TAccountBase)
  private
    FOwner: string;
  public
    constructor Create(Owner: string; InitialBalance: Double);
    procedure PrintStatement;
  end;

{ TAccountBase }

constructor TAccountBase.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure TAccountBase.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure TAccountBase.Withdraw(Amount: Double);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount
  else
    WriteLn('Insufficient funds for withdrawal');
end;

function TAccountBase.Balance: Double;
begin
  Result := FBalance;
end;

{ TAccount }

constructor TAccount.Create(Owner: string; InitialBalance: Double);
begin
  inherited Create(InitialBalance);
  FOwner := Owner;
end;

procedure TAccount.PrintStatement;
begin
  WriteLn('Account owner: ', FOwner);
  WriteLn('Current balance: ', FBalance:0:2);
end;

var
  Account: TAccount;
begin
  Account := TAccount.Create('John Doe', 1000.00);
  try
    Account.Deposit(500.00);
    Account.Withdraw(200.00);
    Account.PrintStatement;
  finally
    Account.Free;
  end;
end.
