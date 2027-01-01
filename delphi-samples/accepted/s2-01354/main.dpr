program DiceGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  EDiceInvalid = class(Exception);

  TDice = record
    D1, D2: Integer;
    constructor Create(D1, D2: Integer);
    function Sum: Integer;
  end;

constructor TDice.Create(D1, D2: Integer);
begin
  if (D1 < 1) or (D1 > 6) or (D2 < 1) or (D2 > 6) then
    raise EDiceInvalid.Create('Invalid dice values');
  Self.D1 := D1;
  Self.D2 := D2;
end;

function TDice.Sum: Integer;
begin
  Result := D1 + D2;
end;

var
  Dice: TDice;
  Sum: Integer;
begin
  try
    Dice := TDice.Create(3, 4);
    Sum := Dice.Sum;
    if Sum = 7 then
      Writeln('You win!')
    else
      Writeln('You lose');
  except
    on E: EDiceInvalid do
      Writeln('Invalid dice values!');
  end;
end.
