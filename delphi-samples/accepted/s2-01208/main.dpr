program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBankAccount = class
  private
    FBalance: Integer;
    FOwner: string;
  public
    property Balance: Integer read FBalance write FBalance;
    property Owner: string read FOwner write FOwner;
    constructor Create(Owner: string; InitialBalance: Integer);
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    procedure ApplyInterest(Rate: Single);
  end;

{ TBankAccount }

constructor TBankAccount.Create(Owner: string; InitialBalance: Integer);
begin
  FOwner := Owner;
  FBalance := InitialBalance;
end;

procedure TBankAccount.Deposit(Amount: Integer);
begin
  if Amount <= 0 then
    raise Exception.Create('Deposit amount must be positive');
  FBalance := FBalance + Amount;
end;

procedure TBankAccount.Withdraw(Amount: Integer);
begin
  if Amount <= 0 then
    raise Exception.Create('Withdrawal amount must be positive');
  if Amount > FBalance then
    raise Exception.Create('Insufficient funds');
  FBalance := FBalance - Amount;
end;

procedure TBankAccount.ApplyInterest(Rate: Single);
begin
  if Rate < 0 then
    raise Exception.Create('Interest rate must be non-negative');
  FBalance := Round(FBalance * (1 + Rate));
end;

var
  Account: TBankAccount;
begin
  Account := TBankAccount.Create('Alice', 1000);
  try
    Writeln('Current balance: ', Account.Balance);
    Account.Deposit(200);
    Writeln('Current balance: ', Account.Balance);
    Account.Withdraw(50);
    Writeln('Current balance: ', Account.Balance);
    Account.ApplyInterest(0.05);
    Writeln('Balance after interest: ', Account.Balance);
    Account.Deposit(100);
    Writeln('Current balance: ', Account.Balance);
    Account.Withdraw(300);
    Writeln('Current balance: ', Account.Balance);
    Account.ApplyInterest(0.03);
    Writeln('Balance after interest: ', Account.Balance);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
  Account.Free;
end.
