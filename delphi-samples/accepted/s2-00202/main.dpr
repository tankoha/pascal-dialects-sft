program LongestIncreasingRun;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  count: Integer;
  prev, current: Integer;
  currentRun, maxRun: Integer;
begin
  ReadLn(count);
  if count = 0 then Exit;

  ReadLn(prev);
  currentRun := 1;
  maxRun := 1;

  for var i := 2 to count do
  begin
    ReadLn(current);
    if current > prev then
    begin
      Inc(currentRun);
      if currentRun > maxRun then
        maxRun := currentRun;
    end
    else
      currentRun := 1;
    prev := current;
  end;

  Writeln(maxRun);
end.
