unit BankAccount;

interface

uses
  System.SysUtils;

type
  TBankAccount = class
  private
    FBalance: Integer;
  public
    property Balance: Integer read FBalance;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function GetStatus: string;
  end;

implementation

procedure TBankAccount.Deposit(Amount: Integer);
begin
  if Amount > 0 then
    FBalance := FBalance + Amount;
end;

procedure TBankAccount.Withdraw(Amount: Integer);
begin
  if Amount > 0 then
    FBalance := FBalance - Amount;
end;

function TBankAccount.GetStatus: string;
begin
  Result := 'Balance: ' + IntToStr(FBalance);
end;

end.
