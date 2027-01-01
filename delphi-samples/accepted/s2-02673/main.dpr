program TicTacToeDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, TicTacToe in 'TicTacToe.pas';

var
  Game: TTicTacToe;
begin
  Game := TTicTacToe.Create;
  try
    // Fixed sequence of moves
    Game.MakeMove('X', 0, 0);
    Game.DisplayBoard;
    Writeln;

    Game.MakeMove('O', 1, 1);
    Game.DisplayBoard;
    Writeln;

    Game.MakeMove('X', 0, 1);
    Game.DisplayBoard;
    Writeln;

    Game.MakeMove('O', 1, 0);
    Game.DisplayBoard;
    Writeln;

    Game.MakeMove('X', 0, 2);
    Game.DisplayBoard;
    Writeln;

    Game.MakeMove('O', 1, 2);
    Game.DisplayBoard;
    Writeln;

    Game.MakeMove('X', 2, 1);
    Game.DisplayBoard;
    Writeln;

    Writeln('Winner: ', Game.CheckWinner);
  finally
    Game.Free;
  end;
end.
