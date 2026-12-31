program LeapYearCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  Year: Integer;
  LeapCount: Integer;
begin
  LeapCount := 0;
  while not SeekEof do
  begin
    Read(Year);
    if (Year mod 4 = 0) and (Year mod 100 <> 0) or (Year mod 400 = 0) then
      Inc(LeapCount);
  end;
  WriteLn(LeapCount);
end.
