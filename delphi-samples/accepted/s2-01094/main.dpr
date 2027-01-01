program StockChanges;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStockChange = class
    Change: Integer;
    procedure Apply(var Stock: Integer);
  end;

procedure TStockChange.Apply(var Stock: Integer);
begin
  Stock := Stock + Change;
end;

var
  StockChange: TStockChange;
  TotalStock: Integer;
begin
  TotalStock := 0;
  StockChange := TStockChange.Create;
  try
    while not Eof do
    begin
      ReadLn(StockChange.Change);
      StockChange.Apply(TotalStock);
    end;
  finally
    StockChange.Free;
  end;
  WriteLn('Total stock: ', TotalStock);
end.
