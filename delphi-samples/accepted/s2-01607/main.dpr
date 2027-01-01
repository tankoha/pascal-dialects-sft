program LeapYearCheck;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDate = record
    Day, Month, Year: Integer;
  end;

var
  Date2024: TDate;
begin
  Date2024.Day := 1;
  Date2024.Month := 1;
  Date2024.Year := 2024;

  if (Date2024.Year mod 4 = 0) and (Date2024.Year mod 100 <> 0) or (Date2024.Year mod 400 = 0) then
    Writeln('2024 is a leap year.')
  else
    Writeln('2024 is not a leap year.');
end.
