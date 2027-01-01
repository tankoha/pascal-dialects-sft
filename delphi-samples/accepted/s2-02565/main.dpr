program TestRockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, RockPaperScissorsGame;

var
  Game1, Game2: RockPaperScissors;
begin
  Game1 := RockPaperScissors.Create('rock', 'scissors');
  Writeln('Round 1: ', Game1.Play);
  Game1.Free;

  Game2 := RockPaperScissors.Create('paper', 'rock');
  Writeln('Round 2: ', Game2.Play);
  Game2.Free;
end.
