program AccountProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, AccountTypes;

var
  Account: TAccount;
  Log: TLog<Integer>;
  Line: string;
  Amount: Integer;
  Code: Integer;
  i: Integer;
begin
  Account := TAccount.Create;
  Log := TLog<Integer>.Create;
  try
    for i := 1 to 5 do
    begin
      ReadLn(Line);
      Code := IOResult;
      if Code = 0 then
      begin
        if TryStrToInt(Line, Amount) then
        begin
          if Amount > 0 then
          begin
            if Account.Deposit(Amount) then
              Log.Add(Amount)
            else
              Writeln('invalid input');
          end
          else if Amount < 0 then
          begin
            if Account.Withdraw(Amount) then
              Log.Add(Amount)
            else
              Writeln('refused: ', Amount * -1);
          end;
        end
        else
          Writeln('invalid input');
      end;
    end;

    Writeln('Balance: ', Account.Balance);
    Writeln('Bookings: ', Log.Count);
  finally
    Log.Free;
  end;
end.
