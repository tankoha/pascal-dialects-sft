program FindMinMax;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TPosition = record
    Value: Integer;
    Index: Integer;
  end;

var
  N: Integer;
  MinPos, MaxPos: TPosition;
  Pos: Integer;
begin
  Pos := 0;
  MinPos.Value := High(Integer);
  MaxPos.Value := Low(Integer);

  while not SeekEof do
  begin
    Read(N);
    Inc(Pos);

    if N < MinPos.Value then
    begin
      MinPos.Value := N;
      MinPos.Index := Pos;
    end;

    if N > MaxPos.Value then
    begin
      MaxPos.Value := N;
      MaxPos.Index := Pos;
    end;
  end;

  WriteLn('min: ', MinPos.Value, ' at position ', MinPos.Index);
  WriteLn('max: ', MaxPos.Value, ' at position ', MaxPos.Index);
end.
