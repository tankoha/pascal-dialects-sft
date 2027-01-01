program DiceGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDiceRoll = record
    Dice1, Dice2: Integer;
  end;

  TUtils = class
  public
    class function RollDice<T>: TDiceRoll;
  end;

class function TUtils.RollDice<T>: TDiceRoll;
begin
  Result.Dice1 := 3;
  Result.Dice2 := 2;
end;

var
  Roll: TDiceRoll;
  Total: Integer;
begin
  Roll := TUtils.RollDice<Integer>;
  Total := Roll.Dice1 + Roll.Dice2;
  WriteLn(Format('Dice 1: %d, Dice 2: %d, Total: %d', [Roll.Dice1, Roll.Dice2, Total]));
end.
