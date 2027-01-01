program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TCurrency = record
    Value: Int64;
  end;

  EInsufficientFunds = class(Exception)
  end;

  TBankAccount = class
  private
    FBalance: TCurrency;
  public
    constructor Create(InitialBalance: TCurrency);
    procedure Deposit(Amount: Int64);
    procedure Withdraw(Amount: Int64);
    function Balance: Int64;
  end;

{ TBankAccount }

constructor TBankAccount.Create(InitialBalance: TCurrency);
begin
  FBalance := InitialBalance;
end;

procedure TBankAccount.Deposit(Amount: Int64);
begin
  FBalance.Value := FBalance.Value + Amount;
end;

procedure TBankAccount.Withdraw(Amount: Int64);
begin
  if Amount > FBalance.Value then
    raise EInsufficientFunds.Create('Insufficient funds for withdrawal');
  FBalance.Value := FBalance.Value - Amount;
end;

function TBankAccount.Balance: Int64;
begin
  Result := FBalance.Value;
end;

var
  Account: TBankAccount;
  InitialBalance, DepositAmount, WithdrawAmount1, WithdrawAmount2: TCurrency;
  AttemptedWithdraw: Int64;
begin
  InitialBalance.Value := 100;
  DepositAmount.Value := 50;
  WithdrawAmount1.Value := 30;
  WithdrawAmount2.Value := 200;

  Account := TBankAccount.Create(InitialBalance);
  try
    Writeln('Initial balance: ', Account.Balance);

    Account.Deposit(DepositAmount.Value);
    Writeln('After deposit of ', DepositAmount.Value, ': ', Account.Balance);

    Account.Withdraw(WithdrawAmount1.Value);
    Writeln('After withdrawal of ', WithdrawAmount1.Value, ': ', Account.Balance);

    AttemptedWithdraw := WithdrawAmount2.Value;
    try
      Account.Withdraw(AttemptedWithdraw);
    except
      on E: EInsufficientFunds do
        Writeln('Exception: ', E.Message);
    end;
  finally
    Account.Free;
  end;
end.
