program DiceGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TGameOutcome = (Win, Lose, Draw);

var
  outcome: TGameOutcome;
begin
  var die1 := Random(6) + 1;
  var die2 := Random(6) + 1;
  Writeln(die1);
  Writeln(die2);

  var sum := die1 + die2;
  case sum of
    2, 3, 12: outcome := Lose;
    7, 11: outcome := Win;
  else
    outcome := Draw;
  end;

  case outcome of
    Win: Writeln('Win');
    Lose: Writeln('Lose');
    Draw: Writeln('Draw');
  end;
end.
