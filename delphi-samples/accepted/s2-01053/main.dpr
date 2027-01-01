program BankAccountSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  BankAccount = class
  private
    FName: string;
    FBalance: Integer;
  public
    property Name: string read FName write FName;
    property Balance: Integer read FBalance write FBalance;
    constructor Create(Name: string; Balance: Integer);
    function Withdraw(Amount: Integer): Boolean;
  end;

  SavingsAccount = class(BankAccount)
  private
    FInterestRate: Integer;
  public
    property InterestRate: Integer read FInterestRate write FInterestRate;
    procedure ApplyInterest;
  end;

{ BankAccount }

constructor BankAccount.Create(Name: string; Balance: Integer);
begin
  FName := Name;
  FBalance := Balance;
end;

function BankAccount.Withdraw(Amount: Integer): Boolean;
begin
  if Amount <= FBalance then
  begin
    FBalance := FBalance - Amount;
    Result := True;
  end
  else
    Result := False;
end;

{ SavingsAccount }

procedure SavingsAccount.ApplyInterest;
begin
  FBalance := FBalance + (FBalance * FInterestRate div 100);
end;

var
  Account: SavingsAccount;
begin
  Account := SavingsAccount.Create('John Doe', 1000);
  try
    Account.InterestRate := 10;
    Writeln('Initial balance: ', Account.Balance);
    Account.ApplyInterest;
    Writeln('Balance after interest: ', Account.Balance);
  finally
    Account.Free;
  end;
end.
