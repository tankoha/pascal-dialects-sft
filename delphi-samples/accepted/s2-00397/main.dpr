program BankSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = class
    Balance: Double;
    constructor Create(InitialBalance: Double);
    procedure Deposit(Amount: Double);
    procedure Withdraw(Amount: Double);
  end;

constructor TAccount.Create(InitialBalance: Double);
begin
  Balance := InitialBalance;
end;

procedure TAccount.Deposit(Amount: Double);
begin
  Balance := Balance + Amount;
  WriteLn('Deposited ', Amount:0:2, '. New balance: ', Balance:0:2);
end;

procedure TAccount.Withdraw(Amount: Double);
begin
  Balance := Balance - Amount;
  WriteLn('Withdrawn ', Amount:0:2, '. New balance: ', Balance:0:2);
end;

var
  Account: TAccount;
  Operations: TList<Double>;
  Op: Double;
begin
  Account := TAccount.Create(1000.00);
  try
    Operations := TList<Double>.Create;
    try
      Operations.Add(500.00); // Deposit
      Operations.Add(-200.00); // Withdraw
      Operations.Add(300.00); // Deposit
      Operations.Add(-100.00); // Withdraw

      for var i := 0 to Operations.Count - 1 do
      begin
        Op := Operations[i];
        if Op > 0 then
          Account.Deposit(Op)
        else
          Account.Withdraw(-Op);
      end;
    finally
      Operations.Free;
    end;
  finally
    Account.Free;
  end;
end.
