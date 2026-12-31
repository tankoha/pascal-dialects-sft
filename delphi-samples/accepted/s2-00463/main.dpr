program AvgTemperature;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  count: Integer;
  temp: Integer;
  sum: Integer;
begin
  ReadLn(count);
  sum := 0;
  for var i := 1 to count do
  begin
    Read(temp);
    sum := sum + temp;
  end;
  Writeln('Average temperature: ', sum div count);
end.
