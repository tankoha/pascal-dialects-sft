program LeapYears;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

var
  Y: Integer;
begin
  for Y := 2000 to 2020 do
    if IsLeapYear(Y) then
      WriteLn(Y);
end.
