program BankAccount;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IAccount = interface
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
    function Balance: Double;
  end;

  EOverdraft = class(Exception);

  TBankAccount = class(TInterfacedObject, IAccount)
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
  if FBalance < Amount then
    raise EOverdraft.Create('Overdraft attempted')
  else
    FBalance := FBalance - Amount;
end;

function TBankAccount.Balance: Double;
begin
  Result := FBalance;
end;

var
  Account: IAccount;
begin
  Account := TBankAccount.Create(100.0);
  try
    Account.Deposit(50.0);
    Writeln('Balance after deposit: ', Format('%.2f', [Account.Balance]));
    Account.Withdraw(30.0);
    Writeln('Balance after withdrawal: ', Format('%.2f', [Account.Balance]));
    try
      Account.Withdraw(200.0);
      Writeln('Balance after overdraft: ', Format('%.2f', [Account.Balance]));
    except
      on E: EOverdraft do
        Writeln('Overdraft attempted');
    end;
  finally
    Account := nil;
  end;
end.
