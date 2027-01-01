program LeapYears;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Year: Integer;
  LeapCount: Integer;
  LeapTotal: Integer;
begin
  LeapCount := 0;
  LeapTotal := 0;
  while not SeekEof do
  begin
    Read(Year);
    if (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0)) then
    begin
      Inc(LeapCount);
      LeapTotal := LeapTotal + Year;
    end;
  end;
  Writeln('Leap years: ', LeapCount);
  Writeln('Total of leap years: ', LeapTotal);
end.
