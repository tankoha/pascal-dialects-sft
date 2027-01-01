program BankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TAccount = class
  private
    FBalance: Integer;
  public
    constructor Create;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function Balance: Integer;
  end;

constructor TAccount.Create;
begin
  FBalance := 0;
end;

procedure TAccount.Deposit(Amount: Integer);
begin
  FBalance := FBalance + Amount;
end;

procedure TAccount.Withdraw(Amount: Integer);
begin
  FBalance := FBalance - Amount;
end;

function TAccount.Balance: Integer;
begin
  Result := FBalance;
end;

var
  Account: TAccount;
  Line: string;
begin
  Account := TAccount.Create;
  try
    while not Eof do
    begin
      ReadLn(Line);
      if Line <> '' then
      begin
        var Amount: Integer := StrToInt(Line);
        if Amount > 0 then
          Account.Deposit(Amount)
        else
          Account.Withdraw(-Amount);
      end;
    end;
    Writeln('Final balance: ', Account.Balance);
  finally
    Account.Free;
  end;
end.
