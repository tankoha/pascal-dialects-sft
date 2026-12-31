program BankSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = record
    Balance: Double;
    procedure Deposit(Amount: Double);
    function Withdraw(Amount: Double): Boolean;
  end;

procedure TAccount.Deposit(Amount: Double);
begin
  Balance := Balance + Amount;
end;

function TAccount.Withdraw(Amount: Double): Boolean;
begin
  if Amount <= Balance then
  begin
    Balance := Balance - Amount;
    Result := True;
  end
  else
    Result := False;
end;

var
  Accounts: TList<TAccount>;
  A: TAccount;
  Success: Boolean;
begin
  Accounts := TList<TAccount>.Create;
  try
    A.Balance := 100.0; Accounts.Add(A);
    A.Balance := 200.0; Accounts.Add(A);
    A.Balance := 300.0; Accounts.Add(A);

    for A in Accounts do
    begin
      Success := A.Withdraw(50.0);
      WriteLn('Withdraw $50 from account with $', Format('%.0f', [A.Balance + 50.0]), ': ', BoolToStr(Success, True));
    end;
  finally
    Accounts.Free;
  end;
end.
