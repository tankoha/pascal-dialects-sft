program OverdraftSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TAccount = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double); virtual;
    function Balance: Double;
  end;

  TOverdraftAccount = class(TAccount)
  private
    FOverdraftLimit: Double;
  public
    constructor Create(InitialBalance, OverdraftLimit: Double);
    procedure Withdraw(Amount: Double); override;
  end;

{ TAccount }

constructor TAccount.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure TAccount.Deposit(Amount: Double);
begin
  FBalance := FBalance + Amount;
end;

procedure TAccount.Withdraw(Amount: Double);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount;
end;

function TAccount.Balance: Double;
begin
  Result := FBalance;
end;

{ TOverdraftAccount }

constructor TOverdraftAccount.Create(InitialBalance, OverdraftLimit: Double);
begin
  inherited Create(InitialBalance);
  FOverdraftLimit := OverdraftLimit;
end;

procedure TOverdraftAccount.Withdraw(Amount: Double);
begin
  if Amount <= FBalance + FOverdraftLimit then
    FBalance := FBalance - Amount;
end;

var
  acc: TOverdraftAccount;
begin
  acc := TOverdraftAccount.Create(50.0, 100.0);
  try
    Writeln('Initial balance: ', acc.Balance:0:2);

    acc.Deposit(20.0);
    Writeln('After deposit of 20: ', acc.Balance:0:2);

    acc.Withdraw(40.0);
    Writeln('After withdrawal of 40: ', acc.Balance:0:2);

    acc.Withdraw(20.0);
    Writeln('After withdrawal of 20: ', acc.Balance:0:2);

    acc.Withdraw(50.0);
    Writeln('After withdrawal of 50: ', acc.Balance:0:2);
  finally
    acc.Free;
  end;
end.
