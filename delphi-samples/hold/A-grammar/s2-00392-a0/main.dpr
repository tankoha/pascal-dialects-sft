program RockPaperScissorsGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRockPaperScissors = class
  public
    function PlayRound(Player1Choice, Player2Choice: TProc<string>): string;
  end;

{ TRockPaperScissors }

function TRockPaperScissors.PlayRound(Player1Choice, Player2Choice: TProc<string>): string;
var
  Choice1, Choice2: string;
begin
  Player1Choice(Choice1);
  Player2Choice(Choice2);

  if Choice1 = Choice2 then
    Result := 'It''s a tie'
  else if (Choice1 = 'rock' and Choice2 = 'scissors') or
         (Choice1 = 'scissors' and Choice2 = 'paper') or
         (Choice1 = 'paper' and Choice2 = 'rock') then
    Result := 'Player 1 wins'
  else
    Result := 'Player 2 wins';
end;

var
  Game: TRockPaperScissors;
begin
  Game := TRockPaperScissors.Create;
  try
    Writeln(Game.PlayRound(
      procedure(var Choice: string) begin Choice := 'rock'; end,
      procedure(var Choice: string) begin Choice := 'scissors'; end));

    Writeln(Game.PlayRound(
      procedure(var Choice: string) begin Choice := 'paper'; end,
      procedure(var Choice: string) begin Choice := 'paper'; end));

    Writeln(Game.PlayRound(
      procedure(var Choice: string) begin Choice := 'scissors'; end,
      procedure(var Choice: string) begin Choice := 'rock'; end));
  finally
    Game.Free;
  end;
end.
