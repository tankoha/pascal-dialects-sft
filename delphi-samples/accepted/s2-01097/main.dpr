program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TBankAccount = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    function Balance: Double;
  end;

constructor TBankAccount.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure TBankAccount.Deposit(Amount: Double);
begin
  if Amount <= 0 then
    raise Exception.CreateFmt('Invalid deposit amount: %f', [Amount]);
  FBalance := FBalance + Amount;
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
    try
      Account.Deposit(50.0);
      Writeln('Balance after first deposit: ', Account.Balance:0:2);
      Account.Deposit(-20.0);
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
    Account.Deposit(30.0);
    Writeln('Balance after recovery: ', Account.Balance:0:2);
  finally
    Account.Free;
  end;
end.
