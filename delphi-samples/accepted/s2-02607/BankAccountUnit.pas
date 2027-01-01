unit BankAccountUnit;

interface

type
  IBankAccount = interface
    function GetBalance: Double;
    procedure Deposit(amount: Double);
    procedure Withdraw(amount: Double);
    property Balance: Double read GetBalance;
  end;

  TOnBalanceChangedEvent = procedure(Sender: TObject; NewBalance: Double) of object;

  BankAccount = class(TInterfacedObject, IBankAccount)
  private
    FBalance: Double;
    FOnBalanceChanged: TOnBalanceChangedEvent;
  public
    function GetBalance: Double;
    procedure Deposit(amount: Double);
    procedure Withdraw(amount: Double);
    property Balance: Double read GetBalance;
    property OnBalanceChanged: TOnBalanceChangedEvent read FOnBalanceChanged write FOnBalanceChanged;
  end;

implementation

function BankAccount.GetBalance: Double;
begin
  Result := FBalance;
end;

procedure BankAccount.Deposit(amount: Double);
begin
  if amount <= 0 then Exit;
  FBalance := FBalance + amount;
  if Assigned(FOnBalanceChanged) then
    FOnBalanceChanged(Self, FBalance);
end;

procedure BankAccount.Withdraw(amount: Double);
begin
  if amount <= 0 then Exit;
  if amount > FBalance then Exit;
  FBalance := FBalance - amount;
  if Assigned(FOnBalanceChanged) then
    FOnBalanceChanged(Self, FBalance);
end;

end.
