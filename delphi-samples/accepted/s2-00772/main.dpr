program SumOfNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

var
  Input: string;
  Numbers: TArray<string>;
  Sum: Integer;
  I: Integer;
begin
  Input := '1,2,3,4,5';
  Numbers := Input.Split([' ', ',']);
  Sum := 0;
  for I := Low(Numbers) to High(Numbers) do
    Sum := Sum + StrToInt(Numbers[I]);
  Writeln(Sum);
end.
