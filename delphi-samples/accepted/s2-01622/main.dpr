program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Account = class
  private
    FBalance: Double;
  public
    constructor Create(InitialBalance: Double);
    function Balance: Double;
    function ApplyInterest: Double; virtual;
  end;

  SavingsAccount = class(Account)
  public
    function ApplyInterest: Double; override;
  end;

  CheckingAccount = class(Account)
  public
    function ApplyInterest: Double; override;
  end;

{ Account }

constructor Account.Create(InitialBalance: Double);
begin
  FBalance := InitialBalance;
end;

function Account.Balance: Double;
begin
  Result := FBalance;
end;

function Account.ApplyInterest: Double;
begin
  Result := FBalance * 1.01; { Default 1% interest }
end;

{ SavingsAccount }

function SavingsAccount.ApplyInterest: Double;
begin
  Result := Balance * 1.05; { 5% interest }
end;

{ CheckingAccount }

function CheckingAccount.ApplyInterest: Double;
begin
  Result := Balance * 1.005; { 0.5% interest }
end;

var
  Savings: SavingsAccount;
  Checking: CheckingAccount;
begin
  Savings := SavingsAccount.Create(1000);
  Checking := CheckingAccount.Create(500);

  try
    Writeln('Savings account after interest: ', Savings.ApplyInterest:0:2);
    Writeln('Checking account after interest: ', Checking.ApplyInterest:0:2);
  finally
    Savings.Free;
    Checking.Free;
  end;
end.
