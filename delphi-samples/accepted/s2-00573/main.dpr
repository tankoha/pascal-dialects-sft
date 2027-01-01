program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  GamePiece = class
  public
    function Beats(other: GamePiece): Boolean; virtual;
  end;

  Rock = class(GamePiece)
  public
    function Beats(other: GamePiece): Boolean; override;
  end;

  Scissors = class(GamePiece)
  public
    function Beats(other: GamePiece): Boolean; override;
  end;

{ GamePiece }

function GamePiece.Beats(other: GamePiece): Boolean;
begin
  Result := False;
end;

{ Rock }

function Rock.Beats(other: GamePiece): Boolean;
begin
  Result := other is Scissors;
end;

{ Scissors }

function Scissors.Beats(other: GamePiece): Boolean;
begin
  Result := other is Rock;
end;

var
  PlayerPiece, ComputerPiece: GamePiece;
begin
  PlayerPiece := Rock.Create;
  ComputerPiece := Scissors.Create;

  try
    if PlayerPiece.Beats(ComputerPiece) then
      Writeln('Player wins')
    else if ComputerPiece.Beats(PlayerPiece) then
      Writeln('Computer wins')
    else
      Writeln('Tie');
  finally
    PlayerPiece.Free;
    ComputerPiece.Free;
  end;
end.
