program CountEvenNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Numbers: array of Integer;
  I, Count: Integer;
begin
  Numbers := [2, 4, 6, 101, -5];
  Count := 0;
  for I := Low(Numbers) to High(Numbers) do
  begin
    if (Numbers[I] >= 1) and (Numbers[I] <= 100) and (Numbers[I] mod 2 = 0) then
      Count := Count + 1;
  end;
  WriteLn(Count);
end.
