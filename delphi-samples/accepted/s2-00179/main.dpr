program TestGameBoard;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, GameBoard;

var
  Board: TGameBoard;
  CurrentPlayer: Char;
  Moves: array of Integer;
  i: Integer;
begin
  Board := TGameBoard.Create(3, 3);
  try
    Moves := [0, 0, 1, 1, 2, 2, 0, 1, 2];
    CurrentPlayer := 'X';
    for i := 0 to High(Moves) do
    begin
      Board.Place(CurrentPlayer, Moves[i div 2], Moves[i mod 2]);
      if Board.IsFull then
        Break;
      CurrentPlayer := Char(Ord(CurrentPlayer) Xor Ord('X') Xor Ord('O'));
    end;
    Writeln('Game over. Board is full.');
  finally
    Board.Free;
  end;
end.
