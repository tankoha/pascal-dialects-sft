program TokenGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDirections = (Left, Right);

var
  Position: Integer = 2;
  Direction: TDirections;
  Input: Char;

procedure Move<T>(var Value: T; Dir: TDirections);
begin
  if Dir = Left then
    Dec(Value)
  else
    Inc(Value);
end;

begin
  Writeln('Token position: ', Position);
  Writeln('Enter L to move left or R to move right (Q to quit): ');

  while (Position > 0) and (Position < 4) do
  begin
    ReadLn(Input);
    Input := UpCase(Input);
    case Input of
      'L': begin
        Direction := Left;
        Move(Position, Direction);
        Writeln('Token position: ', Position);
      end;
      'R': begin
        Direction := Right;
        Move(Position, Direction);
        Writeln('Token position: ', Position);
      end;
      'Q': Break;
    end;
    Writeln('Enter L to move left or R to move right (Q to quit): ');
  end;
end.
