program MemoryGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TCard = record
    IsFlipped: Boolean;
    constructor Create(IsFlipped: Boolean);
  end;

  TGame = class
  private
    FCards: TList<TCard>;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure FlipCard(Row, Col: Integer);
    function CheckWin: Boolean;
  end;

{ TCard }

constructor TCard.Create(IsFlipped: Boolean);
begin
  Self.IsFlipped := IsFlipped;
end;

{ TGame }

constructor TGame.Create(Rows, Cols: Integer);
begin
  FCards := TList<TCard>.Create;
  for var r := 0 to Rows - 1 do
    for var c := 0 to Cols - 1 do
      FCards.Add(TCard.Create(False));
end;

destructor TGame.Destroy;
begin
  FCards.Free;
  inherited;
end;

procedure TGame.FlipCard(Row, Col: Integer);
var
  Index: Integer;
  Card: TCard;
begin
  Index := Row * 2 + Col;
  if (Index >= 0) and (Index < FCards.Count) then
  begin
    Card := FCards[Index];
    Card.IsFlipped := True;
    FCards[Index] := Card;
  end;
end;

function TGame.CheckWin: Boolean;
begin
  Result := True;
  for var Card in FCards do
    if not Card.IsFlipped then
    begin
      Result := False;
      Break;
    end;
end;

var
  Game: TGame;
begin
  Game := TGame.Create(3, 2);
  try
    Game.FlipCard(0, 0);
    Game.FlipCard(0, 1);
    Game.FlipCard(1, 0);
    Game.FlipCard(1, 1);
    Game.FlipCard(2, 0);
    Game.FlipCard(2, 1);

    if Game.CheckWin then
      Writeln('Win!');
  finally
    Game.Free;
  end;
end.
