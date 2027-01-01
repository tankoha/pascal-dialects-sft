program FindEvenNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TParity = (Even, Odd);

var
  evenNumbers: set of TParity;
  i: Integer;
begin
  evenNumbers := [Even];
  for i := 1 to 20 do
  begin
    if TParity(i mod 2) in evenNumbers then
      WriteLn(i);
  end;
end.
