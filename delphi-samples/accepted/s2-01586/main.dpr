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

  Paper = class(GamePiece)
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

{ Paper }

function Paper.Beats(other: GamePiece): Boolean;
begin
  Result := other is Rock;
end;

{ Scissors }

function Scissors.Beats(other: GamePiece): Boolean;
begin
  Result := other is Paper;
end;

var
  pieces: array of GamePiece;
  i, j: Integer;
begin
  pieces := [Rock.Create, Paper.Create, Scissors.Create];
  try
    for var i := 0 to High(pieces) do
      for var j := 0 to High(pieces) do
        Writeln(pieces[i].ClassName, ' beats ', pieces[j].ClassName, '? ', BoolToStr(pieces[i].Beats(pieces[j]), True));
  finally
    for var i := 0 to High(pieces) do
      pieces[i].Free;
  end;
end.
