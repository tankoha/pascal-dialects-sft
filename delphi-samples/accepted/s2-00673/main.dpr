program DiceGameSimulator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  DiceGame = class
  private
    FRolls: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    function TotalSum: Integer;
  end;

{ DiceGame }

constructor DiceGame.Create;
begin
  FRolls := TList<Integer>.Create;
  FRolls.Add(3);
  FRolls.Add(4);
  FRolls.Add(5);
  FRolls.Add(6);
  FRolls.Add(2);
  FRolls.Add(1);
end;

destructor DiceGame.Destroy;
begin
  FRolls.Free;
  inherited;
end;

function DiceGame.TotalSum: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FRolls.Count - 1 do
    Result := Result + FRolls[I];
end;

var
  Game: DiceGame;
begin
  Game := DiceGame.Create;
  try
    Writeln(Game.TotalSum);
  finally
    Game.Free;
  end;
end.
