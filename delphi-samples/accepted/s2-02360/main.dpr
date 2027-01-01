program NimGameTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, NimGameUnit;

var
  game: NimGame;
  stacks: TArray<Integer>;
  i: Integer;
begin
  game := NimGame.Create(5, 3, 7);
  try
    game.PlayTurn(1, 2);  // Player removes 2 from pile 1
    game.PlayTurn(3, 4);  // Player removes 4 from pile 3
    stacks := game.GetStacks;
    for i := 0 to High(stacks) do
      WriteLn('Pile ', i + 1, ': ', stacks[i]);
  finally
    game.Free;
  end;
end.
