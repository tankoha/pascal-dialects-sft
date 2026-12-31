unit Simulation;

interface

uses
  System.SysUtils;

type
  BankAccount = class
  private
    FBalance: Integer;
    FValidate: function(Amount: Integer): Boolean;
  public
    constructor Create;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function Balance: Integer;
  end;

implementation

{ BankAccount }

constructor BankAccount.Create;
begin
  FBalance := 0;
  FValidate := function(Amount: Integer): Boolean
    begin
      Result := Amount > 0;
    end;
end;

procedure BankAccount.Deposit(Amount: Integer);
begin
  if FValidate(Amount) then
    FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Integer);
begin
  if FValidate(Amount) then
    FBalance := FBalance - Amount;
end;

function BankAccount.Balance: Integer;
begin
  Result := FBalance;
end;

end.
