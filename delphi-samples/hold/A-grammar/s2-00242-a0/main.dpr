program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.StrUtils;

type
  GameElement = class
  public
    function Beats(const Other: GameElement): Boolean; virtual;
  end;

  Rock = class(GameElement)
  public
    function Beats(const Other: GameElement): Boolean; override;
  end;

  Paper = class(GameElement)
  public
    function Beats(const Other: GameElement): Boolean; override;
  end;

  Scissors = class(GameElement)
  public
    function Beats(const Other: GameElement): Boolean; override;
  end;

{ GameElement }

function GameElement.Beats(const Other: GameElement): Boolean;
begin
  Result := False;
end;

{ Rock }

function Rock.Beats(const Other: GameElement): Boolean;
begin
  Result := Other is Scissors;
end;

{ Paper }

function Paper.Beats(const Other: GameElement): Boolean;
begin
  Result := Other is Rock;
end;

{ Scissors }

function Scissors.Beats(const Other: GameElement): Boolean;
begin
  Result := Other is Paper;
end;

var
  computerChoice: GameElement;
  playerChoice: GameElement;
  playerInput: string;
  randomIndex: Integer;
begin
  randomIndex := Random(3) + 1;
  case randomIndex of
    1: computerChoice := Rock.Create;
    2: computerChoice := Paper.Create;
    3: computerChoice := Scissors.Create;
  end;

  Write('Enter your choice (rock, paper, scissors): ');
  ReadLn(playerInput);

  case LowerCase(playerInput) of
    'rock': playerChoice := Rock.Create;
    'paper': playerChoice := Paper.Create;
    'scissors': playerChoice := Scissors.Create;
    else
    begin
      Writeln('Invalid choice!');
      Exit;
    end;
  end;

  try
    if playerChoice.Beats(computerChoice) then
      Writeln('You win!')
    else if computerChoice.Beats(playerChoice) then
      Writeln('Computer wins!')
    else
      Writeln('It''s a tie!');
  finally
    playerChoice.Free;
    computerChoice.Free;
  end;
end.
