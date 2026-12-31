program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TTransaction = class
  private
    FAmount: Double;
    FDescription: string;
  public
    constructor Create(Amount: Double; const Description: string);
    function GetAmount: Double;
    function GetDescription: string;
  end;

  TAccount = class
  private
    FBalance: Double;
    FTransactions: TList<TTransaction>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Deposit(Amount: Double; const Description: string);
    procedure Withdraw(Amount: Double; const Description: string);
    function GetBalance: Double;
    procedure PrintTransactions;
  end;

{ TTransaction }

constructor TTransaction.Create(Amount: Double; const Description: string);
begin
  FAmount := Amount;
  FDescription := Description;
end;

function TTransaction.GetAmount: Double;
begin
  Result := FAmount;
end;

function TTransaction.GetDescription: string;
begin
  Result := FDescription;
end;

{ TAccount }

constructor TAccount.Create;
begin
  FBalance := 0.0;
  FTransactions := TList<TTransaction>.Create;
end;

destructor TAccount.Destroy;
begin
  FTransactions.Free;
  inherited;
end;

procedure TAccount.Deposit(Amount: Double; const Description: string);
begin
  FBalance := FBalance + Amount;
  FTransactions.Add(TTransaction.Create(Amount, Description));
end;

procedure TAccount.Withdraw(Amount: Double; const Description: string);
begin
  if Amount <= FBalance then
    FBalance := FBalance - Amount
  else
    WriteLn('Insufficient funds for withdrawal: ', Description);
  FTransactions.Add(TTransaction.Create(-Amount, Description));
end;

function TAccount.GetBalance: Double;
begin
  Result := FBalance;
end;

procedure TAccount.PrintTransactions;
var
  i: Integer;
  T: TTransaction;
begin
  WriteLn('Transactions:');
  for i := 0 to FTransactions.Count - 1 do
  begin
    T := FTransactions[i];
    try
      WriteLn(Format('%.2f - %s', [T.GetAmount, T.GetDescription]));
    finally
      T.Free;
    end;
  end;
end;

var
  Account: TAccount;
begin
  Account := TAccount.Create;
  try
    Account.Deposit(100.0, 'Initial deposit');
    Account.Deposit(50.0, 'Salary');
    Account.Withdraw(30.0, 'Groceries');
    Account.Withdraw(200.0, 'Rent'); // Should fail

    WriteLn('Current balance: ', Format('%.2f', [Account.GetBalance]));
    Account.PrintTransactions;
  finally
    Account.Free;
  end;
end.
