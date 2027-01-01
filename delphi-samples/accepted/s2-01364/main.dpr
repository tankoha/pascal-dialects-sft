program BankSimulation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TTransaction = record
    Amount: Integer;
    IsDeposit: Boolean;
  end;

  TFormatTransaction = reference to procedure(const Trans: TTransaction);

  TBankAccount = class
  private
    FBalance: Integer;
    FTransactions: TList<TTransaction>;
    FFormatTransaction: TFormatTransaction;
  public
    constructor Create(InitialBalance: Integer);
    destructor Destroy; override;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    procedure PrintHistory;
  end;

{ TBankAccount }

constructor TBankAccount.Create(InitialBalance: Integer);
begin
  FBalance := InitialBalance;
  FTransactions := TList<TTransaction>.Create;

  FFormatTransaction := procedure(const Trans: TTransaction)
    begin
      if Trans.IsDeposit then
        WriteLn('Deposited: ', Trans.Amount)
      else
        WriteLn('Withdrew: ', Trans.Amount);
    end;
end;

destructor TBankAccount.Destroy;
begin
  FTransactions.Free;
  inherited;
end;

procedure TBankAccount.Deposit(Amount: Integer);
var
  Trans: TTransaction;
begin
  FBalance := FBalance + Amount;
  Trans.Amount := Amount;
  Trans.IsDeposit := True;
  FTransactions.Add(Trans);
end;

procedure TBankAccount.Withdraw(Amount: Integer);
var
  Trans: TTransaction;
begin
  FBalance := FBalance - Amount;
  Trans.Amount := Amount;
  Trans.IsDeposit := False;
  FTransactions.Add(Trans);
end;

procedure TBankAccount.PrintHistory;
var
  Trans: TTransaction;
begin
  WriteLn('Transaction History:');
  for Trans in FTransactions do
    FFormatTransaction(Trans);

  WriteLn('Final Balance: ', FBalance);
end;

var
  Account: TBankAccount;
begin
  Account := TBankAccount.Create(1000);
  try
    Account.Deposit(200);
    Account.Withdraw(150);
    Account.Withdraw(500);
    Account.PrintHistory;
  finally
    Account.Free;
  end;
end.
