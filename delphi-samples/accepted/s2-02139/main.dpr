program TicTacToeTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TicTacToeGameUnit;

var
  Game: ITicTacToe;
begin
  Game := TicTacToeGame.Create;
  try
    Game.PlaceMark(0, 0, 'X');
    Game.DisplayBoard;
    Game.PlaceMark(1, 1, 'O');
    Game.DisplayBoard;
    Game.PlaceMark(0, 2, 'X');
    Game.DisplayBoard;
    Game.PlaceMark(2, 0, 'O');
    Game.DisplayBoard;
    Game.PlaceMark(1, 2, 'X');
    Game.DisplayBoard;
  finally
    Game := nil;
  end;
end.
