program DieGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TRollFunc = reference to function: Integer;

var
  Roll: TRollFunc;
  Sum, RollCount: Integer;
begin
  Roll := function: Integer
  begin
    Result := Random(6) + 1;
  end;

  Sum := 0;
  RollCount := 0;
  while (Sum < 10) and (RollCount < 3) do
  begin
    Inc(RollCount);
    Sum := Sum + Roll;
    Writeln('Roll ', RollCount, ': ', Sum);
  end;

  if Sum >= 10 then
    Writeln('You won!')
  else
    Writeln('You lost.');
end.
