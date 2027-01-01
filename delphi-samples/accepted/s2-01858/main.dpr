program DiceGame;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IDice = interface(IInterface)
    function Roll: Integer;
  end;

  TDice = class(TInterfacedObject, IDice)
  public
    function Roll: Integer;
  end;

  TDiceGame = class
  public
    Dice: IDice;
    Score: Integer;
    constructor Create;
    procedure Play;
  end;

constructor TDiceGame.Create;
begin
  Dice := TDice.Create;
  Score := 0;
end;

procedure TDiceGame.Play;
var
  RollResult: Integer;
begin
  RollResult := Dice.Roll;
  Score := Score + RollResult;
  WriteLn('Rolled: ', RollResult);
  WriteLn('Score: ', Score);
end;

function TDice.Roll: Integer;
begin
  Result := Random(6) + 1;
end;

var
  Game: TDiceGame;
begin
  Game := TDiceGame.Create;
  try
    Game.Play;
    Game.Play;
    Game.Play;
  finally
    Game.Free;
  end;
end.
