program TimeConverter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Minutes: Integer;
begin
  while not Eof do
  begin
    ReadLn(Minutes);
    WriteLn(Format('%2.2d:%2.2d', [Minutes div 60, Minutes mod 60]));
  end;
end.
