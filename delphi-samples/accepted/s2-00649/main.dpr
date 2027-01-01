program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  RPSGame = class
  public
    function Play(choice1, choice2: string): string;
  end;

function RPSGame.Play(choice1, choice2: string): string;
var
  outcome: string;
begin
  if choice1 = choice2 then
    outcome := 'It''s a tie'
  else if (choice1 = 'rock') and (choice2 = 'scissors') or
         ((choice1 = 'paper') and (choice2 = 'rock')) or
         ((choice1 = 'scissors') and (choice2 = 'paper')) then
    outcome := 'Player 1 wins'
  else
    outcome := 'Player 2 wins';
  Play := outcome;
end;

var
  game: RPSGame;
  results: TList<string>;
begin
  game := RPSGame.Create;
  try
    results := TList<string>.Create;
    try
      results.Add(game.Play('rock', 'scissors'));
      results.Add(game.Play('paper', 'rock'));
      results.Add(game.Play('scissors', 'paper'));
      results.Add(game.Play('rock', 'paper'));
      results.Add(game.Play('paper', 'scissors'));
      results.Add(game.Play('scissors', 'rock'));
      results.Add(game.Play('rock', 'rock'));

      for var i := 0 to results.Count - 1 do
        Writeln(results[i]);
    finally
      results.Free;
    end;
  finally
    game.Free;
  end;
end.
