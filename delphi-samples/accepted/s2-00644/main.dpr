program BankAccountSimulation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  BankAccount = class
  private
    FBalance: Integer;
  public
    constructor Create;
    procedure Deposit(Amount: Integer);
    procedure Withdraw(Amount: Integer);
    function GetBalance: Integer;
  end;

{ BankAccount }

constructor BankAccount.Create;
begin
  FBalance := 0;
end;

procedure BankAccount.Deposit(Amount: Integer);
begin
  FBalance := FBalance + Amount;
end;

procedure BankAccount.Withdraw(Amount: Integer);
begin
  FBalance := FBalance - Amount;
end;

function BankAccount.GetBalance: Integer;
begin
  Result := FBalance;
end;

var
  Account: BankAccount;
  Line: string;
  Amount: Integer;
begin
  Account := BankAccount.Create;
  try
    while not Eof do
    begin
      ReadLn(Line);
      if TryStrToInt(Line, Amount) then
      begin
        if Amount > 0 then
          Account.Deposit(Amount)
        else
          Account.Withdraw(-Amount);
      end
      else
      begin
        Writeln('Error: Invalid input "', Line, '"');
      end;
    end;
    Writeln('Final balance: ', Account.GetBalance);
  finally
    Account.Free;
  end;
end.
