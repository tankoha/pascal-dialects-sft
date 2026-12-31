program SumCSV;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  Input: string;
  Numbers: TArray<string>;
  Sum: Integer;
  Chars: TArray<Char>;
begin
  Input := '3,7,2,5';
  Chars := [' ', ','];
  Numbers := Input.Split(Chars);
  Sum := 0;
  for var Number in Numbers do
    Sum := Sum + StrToInt(Number);
  WriteLn(Sum);
end.
