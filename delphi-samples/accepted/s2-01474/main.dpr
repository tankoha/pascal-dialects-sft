program DiceGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  InvalidMoveException = class(Exception)
  end;

  IGame = interface
    procedure Play;
  end;

  TDiceGame = class(TInterfacedObject, IGame)
  private
    FPlayerName: string;
  public
    constructor Create(PlayerName: string);
    procedure PlayRound;
    procedure Play;
  end;

constructor TDiceGame.Create(PlayerName: string);
begin
  FPlayerName := PlayerName;
end;

procedure TDiceGame.PlayRound;
var
  Die1, Die2: Integer;
  Sum: Integer;
begin
  Randomize;
  Die1 := Random(6) + 1;
  Die2 := Random(6) + 1;
  Sum := Die1 + Die2;
  if (Sum < 2) or (Sum > 12) then
    raise InvalidMoveException.Create('Invalid dice sum: ' + IntToStr(Sum));
  Writeln(FPlayerName, ' rolled ', Die1, ' and ', Die2, '. Sum: ', Sum);
end;

procedure TDiceGame.Play;
begin
  try
    PlayRound;
  except
    on E: InvalidMoveException do
      Writeln('Exception: ', E.Message);
  end;
end;

var
  Game: IGame;
begin
  Game := TDiceGame.Create('Alice');
  Game.Play;
  Game.Play;
end.
