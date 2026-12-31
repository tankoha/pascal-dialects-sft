program TokenGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDirections = (Left, Right);

  Dummy = class
  public
    class procedure Move<T>(var Value: T; Dir: TDirections);
  end;

var
  Position: Integer = 2;
  Moves: array[0..3] of TDirections = (Left, Left, Right, Right);
  I: Integer;

class procedure Dummy.Move<T>(var Value: T; Dir: TDirections);
begin
  if Dir = Left then
    Dec(Value)
  else
    Inc(Value);
end;

begin
  Writeln('Token position: ', Position);

  for I := 0 to 3 do
  begin
    Dummy.Move<Integer>(Position, Moves[I]);
    Writeln('Token position: ', Position);
    if (Position = 0) or (Position = 4) then
      Break;
  end;
end.
