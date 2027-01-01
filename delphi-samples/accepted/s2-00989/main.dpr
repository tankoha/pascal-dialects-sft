program StockChanges;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Change: Integer;
  Total: Integer;
  Code: Integer;
  Msg: string;
begin
  Total := 0;
  while not Eof do
  begin
    ReadLn(Change);
    Code := IOResult;
    if Code <> 0 then
    begin
      Msg := 'Invalid input: ' + IntToStr(Change);
      raise Exception.Create(Msg);
    end
    else
      Total := Total + Change;
  end;
  Writeln(Total);
end.
