program BoundingBox;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDirection = (N, E, S, W);
  TDirectionSet = set of TDirection;

var
  DirSet: TDirectionSet;
  MinX, MaxX, MinY, MaxY: Integer;
  InputLine: string;
begin
  InputLine := 'N E S W';
  DirSet := [];
  for var C in InputLine do
    if C = 'N' then DirSet := DirSet + [N]
    else if C = 'E' then DirSet := DirSet + [E]
    else if C = 'S' then DirSet := DirSet + [S]
    else if C = 'W' then DirSet := DirSet + [W];

  MinX := 0; MaxX := 0; MinY := 0; MaxY := 0;
  if (N in DirSet) then MaxY := 1;
  if (E in DirSet) then MaxX := 1;
  if (S in DirSet) then MinY := -1;
  if (W in DirSet) then MinX := -1;

  Writeln(MinX);
  Writeln(MaxX);
  Writeln(MinY);
  Writeln(MaxY);
end.
