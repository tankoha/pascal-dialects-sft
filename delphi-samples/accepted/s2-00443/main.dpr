program StockChanges;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStockStats = record
    TotalChange: Integer;
  end;

var
  Stats: TStockStats;
  Change: Integer;
begin
  Stats.TotalChange := 0;
  while not Eof do
  begin
    ReadLn(Change);
    Stats.TotalChange := Stats.TotalChange + Change;
  end;
  WriteLn(Stats.TotalChange);
end.
