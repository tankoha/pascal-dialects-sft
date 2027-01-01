program TicTacToeTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TicTacToe;

var
  Board: TBoard;
begin
  Board.Clear;
  Board.Cells[1, 1] := 'X';
  Board.Cells[2, 2] := 'O';
  Board.Cells[3, 3] := 'X';
  PrintBoard(Board);
  Writeln('Winner: ', Board.GetWinner);
  Writeln('Full: ', BoolToStr(Board.IsFull, True));
end.
