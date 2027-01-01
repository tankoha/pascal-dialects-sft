program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TGame = class
    procedure Play(choice1, choice2: string);
  end;

{ TGame }

procedure TGame.Play(choice1, choice2: string);
begin
  var Compare := procedure(const A, B: string)
  begin
    if A = B then
      Writeln('It''s a tie')
    else if ((A = 'rock') and (B = 'scissors')) or
           ((A = 'scissors') and (B = 'paper')) or
           ((A = 'paper') and (B = 'rock')) then
      Writeln('Player 1 wins')
    else
      Writeln('Player 2 wins');
  end;
  Compare(choice1, choice2);
end;

var
  Game: TGame;
begin
  Game := TGame.Create;
  try
    Game.Play('rock', 'scissors');
    Game.Play('paper', 'rock');
    Game.Play('scissors', 'paper');
    Game.Play('rock', 'rock');
  finally
    Game.Free;
  end;
end.
