program DiceGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  DiceGame = interface
    function Play(Rolls: Integer): Integer;
  end;

  EDiceGameException = class(Exception);

  StandardDiceGame = class(TInterfacedObject, DiceGame)
  public
    function Play(Rolls: Integer): Integer;
  end;

{ StandardDiceGame }

function StandardDiceGame.Play(Rolls: Integer): Integer;
var
  Sum: Integer;
  i: Integer;
begin
  if (Rolls < 1) or (Rolls > 100) then
    raise EDiceGameException.CreateFmt('Invalid number of rolls: %d', [Rolls]);

  Sum := 0;
  for i := 1 to Rolls do
    Sum := Sum + Random(6) + 1;

  Result := Sum;
end;

var
  Game: DiceGame;
  Sum: Integer;
begin
  Game := StandardDiceGame.Create;
  try
    Sum := Game.Play(5);
    Writeln(Sum);
  finally
    Game := nil;
  end;
end.
