unit RockPaperScissorsGame;

interface

uses
  System.SysUtils, System.Classes;

type
  Game = class
  public
    function Play: string; virtual;
  end;

  RockPaperScissors = class(Game)
  private
    FMove1, FMove2: string;
  public
    constructor Create(const Move1, Move2: string);
    function Play: string; override;
  end;

implementation

{ Game }

function Game.Play: string;
begin
  Result := 'Base game play';
end;

{ RockPaperScissors }

constructor RockPaperScissors.Create(const Move1, Move2: string);
begin
  inherited Create;
  FMove1 := Move1;
  FMove2 := Move2;
end;

function RockPaperScissors.Play: string;
var
  Move1, Move2: string;
begin
  Move1 := FMove1.ToLower;
  Move2 := FMove2.ToLower;

  if (Move1 = Move2) then
    Result := 'Tie'
  else if ((Move1 = 'rock') and (Move2 = 'scissors')) or
         ((Move1 = 'scissors') and (Move2 = 'paper')) or
         ((Move1 = 'paper') and (Move2 = 'rock')) then
    Result := 'Player 1 wins'
  else
    Result := 'Player 2 wins';
end;

end.
