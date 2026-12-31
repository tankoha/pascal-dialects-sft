program MinMaxPositions;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TMinMax = record
    Min, Max: Integer;
    MinPos, MaxPos: Integer;
    procedure Print;
  end;

procedure TMinMax.Print;
begin
  WriteLn('Min: ', Min, ' at position ', MinPos);
  WriteLn('Max: ', Max, ' at position ', MaxPos);
end;

var
  N: Integer;
  V: Integer;
  MM: TMinMax;
  I: Integer;
begin
  ReadLn(N);
  MM.Min := MaxInt;
  MM.Max := Low(Integer);
  MM.MinPos := 0;
  MM.MaxPos := 0;

  for I := 1 to N do
  begin
    Read(V);
    if V < MM.Min then
    begin
      MM.Min := V;
      MM.MinPos := I;
    end;
    if V > MM.Max then
    begin
      MM.Max := V;
      MM.MaxPos := I;
    end;
  end;

  MM.Print;
end.
