program NimGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPile = (Pile1, Pile2, Pile3);
  TGameState = record
    Piles: array[TPile] of Integer;
    CurrentPlayer: Integer;
    procedure MakeMove;
    function IsGameOver: Boolean;
    function GetLargestPile: TPile;
  end;

{ TGameState }

procedure TGameState.MakeMove;
var
  LargestPile: TPile;
  StonesToRemove: Integer;
begin
  LargestPile := GetLargestPile;
  StonesToRemove := Piles[LargestPile];
  Piles[LargestPile] := 0;
  Writeln(Format('Player %d removes %d stones from pile %d',
    [CurrentPlayer, StonesToRemove, Ord(LargestPile) + 1]));
  CurrentPlayer := 3 - CurrentPlayer;
end;

function TGameState.IsGameOver: Boolean;
begin
  Result := (Piles[Pile1] = 0) and (Piles[Pile2] = 0) and (Piles[Pile3] = 0);
end;

function TGameState.GetLargestPile: TPile;
var
  LargestPile: TPile;
  i: Integer;
begin
  LargestPile := Pile1;
  for i := Ord(Pile2) to Ord(Pile3) do
  begin
    if Piles[TPile(i)] > Piles[LargestPile] then
      LargestPile := TPile(i);
  end;
  Result := LargestPile;
end;

procedure PlayNim;
var
  Game: TGameState;
begin
  Game.Piles[Pile1] := 5;
  Game.Piles[Pile2] := 7;
  Game.Piles[Pile3] := 9;
  Game.CurrentPlayer := 1;

  while not Game.IsGameOver do
    Game.MakeMove;

  Writeln(Format('Player %d wins!', [Game.CurrentPlayer]));
end;

begin
  PlayNim;
end.
