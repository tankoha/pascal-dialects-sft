program StockChanges;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Change: Integer;
  Total: Integer;
begin
  Total := 0;
  while not SeekEof do
  begin
    ReadLn(Change);
    Total := Total + Change;
  end;
  WriteLn(Total);
end.
