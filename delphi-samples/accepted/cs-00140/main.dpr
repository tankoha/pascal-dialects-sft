program TestMyDateUtils;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils, MyDateUtils;

var
  Days: Integer;
begin
  Days := TDateHelper.DaysBetween(EncodeDate(2024, 1, 1), EncodeDate(2024, 1, 16));
  WriteLn(Days);
end.
