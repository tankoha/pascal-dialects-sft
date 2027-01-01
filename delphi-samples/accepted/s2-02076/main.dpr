program VendingMachine;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TChange = record
    Fives, Tens: Integer;
  end;

function ChangeFor(Amount: Integer): TChange;
begin
  Result.Tens := Amount div 10;
  Result.Fives := (Amount mod 10) div 5;
end;

var
  Change: TChange;
begin
  Change := ChangeFor(15);
  Writeln('15 cents: ', Change.Fives, ' five(s) and ', Change.Tens, ' ten(s)');
  Change := ChangeFor(20);
  Writeln('20 cents: ', Change.Fives, ' five(s) and ', Change.Tens, ' ten(s)');
end.
