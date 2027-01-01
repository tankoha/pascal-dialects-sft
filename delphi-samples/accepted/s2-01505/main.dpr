program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  EInsufficientFunds = class(Exception);
  TBankAccount = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    function Balance: Double;
  end;

{ TBankAccount }

constructor TBankAccount.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure TBankAccount.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure TBankAccount.Withdraw(Amount: Double);
begin
  if Amount > FBalance then
    raise EInsufficientFunds.CreateFmt('Insufficient funds. Current balance: %s', [FBalance.ToString])
  else
    FBalance := FBalance - Amount;
end;

function TBankAccount.Balance: Double;
begin
  Result := FBalance;
end;

var
  Account: TBankAccount;
begin
  Account := TBankAccount.Create(100.0);
  try
    Writeln('Initial balance: ', Account.Balance:0:2);

    Account.Deposit(50.0);
    Writeln('After deposit: ', Account.Balance:0:2);

    Account.Withdraw(30.0);
    Writeln('After withdrawal: ', Account.Balance:0:2);

    try
      Account.Withdraw(200.0);
    except
      on E: EInsufficientFunds do
        Writeln('Error: ', E.Message);
    end;

    Writeln('Final balance: ', Account.Balance:0:2);
  finally
    Account.Free;
  end;
end.
