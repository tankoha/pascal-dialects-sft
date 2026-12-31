program TestPadding;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Padding;

var
  Name: string;
begin
  while not Eof do
  begin
    ReadLn(Name);
    Writeln(PadName(Name, poLeft));
  end;
end.
