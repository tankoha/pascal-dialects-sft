program NimGame;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TNimGame = interface
    procedure Play;
  end;

  TNimGameImpl = class(TInterfacedObject, TNimGame)
  private
    FPiles: array[1..3] of Integer;
  public
    procedure Play;
  end;

  TMoveValidator = reference to function(Pile: Integer; Stones: Integer): Boolean;

var
  Game: TNimGame;
  Validator: TMoveValidator;

procedure TNimGameImpl.Play;
var
  Pile, Stones: Integer;
begin
  Validator := function(Pile: Integer; Stones: Integer): Boolean
  begin
    Result := (Pile >= 1) and (Pile <= 3) and (Stones > 0) and (Stones <= FPiles[Pile]);
  end;

  while (FPiles[1] > 0) and (FPiles[2] > 0) and (FPiles[3] > 0) do
  begin
    Writeln('Piles: ', FPiles[1], ' ', FPiles[2], ' ', FPiles[3]);
    Writeln('Enter pile number and stones to remove:');
    ReadLn(Pile, Stones);
    if Validator(Pile, Stones) then
    begin
      FPiles[Pile] := FPiles[Pile] - Stones;
    end
    else
    begin
      Writeln('Invalid move!');
    end;
  end;

  Writeln('Player wins!');
end;

begin
  Game := TNimGameImpl.Create;
  TNimGameImpl(Game).FPiles[1] := 5;
  TNimGameImpl(Game).FPiles[2] := 3;
  TNimGameImpl(Game).FPiles[3] := 7;
  Game.Play;
end.
