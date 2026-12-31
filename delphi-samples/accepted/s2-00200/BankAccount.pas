unit BankAccount;

interface

uses
  System.SysUtils;

type
  TBankAccount = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    property Balance: Double read FBalance;
  end;

implementation

{ TBankAccount }

constructor TBankAccount.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

procedure TBankAccount.Deposit(Amount: Double);
begin
  if Amount > 0 then
    FBalance := FBalance + Amount;
end;

end.
