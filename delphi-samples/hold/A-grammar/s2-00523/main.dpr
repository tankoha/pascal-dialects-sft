program CountOddEven;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumbers = set of 1..10;

var
  Numbers: TNumbers;
  Odd, Even: TNumbers;
  i: Integer;
begin
  Numbers := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  Odd := [];
  Even := [];
  for i := Low(Numbers) to High(Numbers) do
  begin
    if i in Numbers then
    begin
      if i mod 2 = 1 then
        Odd := Odd + [i]
      else
        Even := Even + [i];
    end;
  end;

  WriteLn('Odd numbers: ', Cardinal(Odd));
  WriteLn('Even numbers: ', Cardinal(Even));
end.
