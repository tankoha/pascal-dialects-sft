program TestDateHelper;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, DateHelper;

var
  Helper: TDateHelper;
begin
  Helper := TDateHelper.Create(EncodeDate(2023, 1, 1));
  try
    Writeln('Start date: ', Helper.AddDays(0));
    Writeln('After +5 days: ', Helper.AddDays(5));
    Writeln('After -3 days: ', Helper.SubtractDays(3));
  finally
    Helper.Free;
  end;
end.
