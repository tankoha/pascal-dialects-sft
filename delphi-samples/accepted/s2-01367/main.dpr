program StockChanges;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStockChange = record
    Change: Integer;
    NewLevel: Integer;
  end;

var
  Change: Integer;
  NewLevel: Integer;
  TotalChange: Integer;
  FinalLevel: Integer;
begin
  TotalChange := 0;
  FinalLevel := 0;

  while not Eof do
  begin
    ReadLn(Change, NewLevel);
    TotalChange := TotalChange + Change;
    FinalLevel := FinalLevel + NewLevel;
  end;

  Writeln(TotalChange);
  Writeln(FinalLevel);
end.
