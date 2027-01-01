program MoveScore;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Move: Integer;
  Position: Integer;
  Total: Integer;
begin
  Total := 0;
  Position := 1;
  while not Eof do
  begin
    ReadLn(Move);
    Total := Total + Move * Position;
    Inc(Position);
  end;
  WriteLn(Total);
end.
