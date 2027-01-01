program Nim;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNimState = record
    Pile: Integer;
    Player: Integer;
  end;

procedure MakeMove(var State: TNimState; Stones: Integer);
begin
  State.Pile := State.Pile - Stones;
  State.Player := 3 - State.Player; // Switch player (1 or 2)
end;

var
  State: TNimState;
begin
  State.Pile := 10;
  State.Player := 1;

  MakeMove(State, 2); // Player 1 removes 2 stones
  WriteLn('Pile: ', State.Pile);

  MakeMove(State, 3); // Player 2 removes 3 stones
  WriteLn('Pile: ', State.Pile);

  MakeMove(State, 1); // Player 1 removes 1 stone
  WriteLn('Pile: ', State.Pile);

  MakeMove(State, 2); // Player 2 removes 2 stones
  WriteLn('Pile: ', State.Pile);

  WriteLn('Player ', State.Player, ' wins!');
end.
