program TicTacToeTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TicTacToeUnit;

var
  Game: TTicTacToeGame;
begin
  Game := TTicTacToeGame.Create;
  try
    Game.OnMove := procedure(Sender: TObject)
      begin
        Writeln('Player made move: X at (0,0)');
      end;
    Game.MakeMove('X', 0, 0);
  finally
    Game.Free;
  end;
end.
