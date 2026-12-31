program DecimalToBinary;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

function DecimalToBinaryStr(Value: Integer): string;
var
  I: Integer;
  S: string;
begin
  S := '';
  for I := 31 downto 0 do
  begin
    if (Value and (1 shl I)) <> 0 then
      S := S + '1'
    else
      S := S + '0';
  end;
  Result := S;
end;

var
  Number: Integer;
  BinaryString: string;
begin
  while not Eof do
  begin
    ReadLn(Number);
    BinaryString := DecimalToBinaryStr(Number);
    WriteLn(BinaryString);
  end;
end.
