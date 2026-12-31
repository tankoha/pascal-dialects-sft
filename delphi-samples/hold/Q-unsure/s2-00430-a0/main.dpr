program DecimalToBinary;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  Number: Integer;
  BinaryString: string;
begin
  while not Eof do
  begin
    ReadLn(Number);
    BinaryString := IntToBin(Number, 32);
    WriteLn(BinaryString);
  end;
end.
