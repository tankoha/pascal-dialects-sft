program TestTicTacToe;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TicTacToeBoard;

var
  Board: TTicTacToeBoard<Char>;
begin
  Board := Default(TTicTacToeBoard<Char>);
  Board.PlaceMark(0, 0, 'X');
  Board.PlaceMark(1, 1, 'X');
  Board.PlaceMark(2, 2, 'X');

  Writeln('Has winner: ', BoolToStr(Board.HasWinner, True));
  Writeln('Is (0,0) empty? ', BoolToStr(Board.IsEmpty(0, 0), True));
  Writeln('Is (0,1) empty? ', BoolToStr(Board.IsEmpty(0, 1), True));
end.
