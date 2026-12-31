program BankAccount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Account = record
    Name: string;
    Balance: Double;
    function Debit(Amount, OverdraftLimit: Double): Boolean;
    function Credit(Amount: Double): Boolean;
    function ToString: string;
  end;

function Account.Debit(Amount, OverdraftLimit: Double): Boolean;
begin
  if Amount <= 0 then
    Result := False
  else if Balance - Amount >= -OverdraftLimit then
  begin
    Balance := Balance - Amount;
    Result := True;
  end
  else
    Result := False;
end;

function Account.Credit(Amount: Double): Boolean;
begin
  if Amount <= 0 then
    Result := False
  else
  begin
    Balance := Balance + Amount;
    Result := True;
  end;
end;

function Account.ToString: string;
begin
  Result := 'Name: ' + Name + ', Balance: ' + Balance.ToString('0.00');
end;

var
  Acc: Account;
begin
  Acc.Name := 'Alice';
  Acc.Balance := 1000.0;
  Writeln('Initial account state: ', Acc.ToString);

  if Acc.Debit(500.0, 100.0) then
    Writeln('Debited $500.00: ', Acc.ToString)
  else
    Writeln('Debit failed');

  if Acc.Debit(600.0, 100.0) then
    Writeln('Debited $600.00: ', Acc.ToString)
  else
    Writeln('Debit failed');

  if Acc.Credit(200.0) then
    Writeln('Credited $200.00: ', Acc.ToString)
  else
    Writeln('Credit failed');

  if Acc.Debit(1500.0, 100.0) then
    Writeln('Debited $1500.00: ', Acc.ToString)
  else
    Writeln('Debit failed');
end.
