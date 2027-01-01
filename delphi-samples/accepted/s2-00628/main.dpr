program SumOfEvens;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  N: Integer;
  Sum: Integer;
begin
  Sum := 0;
  while not Eof do
  begin
    ReadLn(N);
    if N mod 2 = 0 then
      Sum := Sum + N;
  end;
  WriteLn(Sum);
end.
