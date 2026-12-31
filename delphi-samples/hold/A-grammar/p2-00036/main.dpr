program NimGame;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  THeap = record
    Stones: Integer;
    procedure Print;
  end;

procedure THeap.Print;
begin
  WriteLn('Heap: ', Stones);
end;

var
  Heaps: array of THeap;
  i, turn, move, heapIndex, valid: Integer;
begin
  SetLength(Heaps, 3);
  Heaps[0].Stones := 5;
  Heaps[1].Stones := 3;
  Heaps[2].Stones := 4;

  turn := 0; // 0 for player, 1 for computer

  while true do
  begin
    WriteLn('Turn ', turn + 1, ': ', if turn = 0 then 'Player' else 'Computer');

    // Print current state
    for i := 0 to High(Heaps) do
      Heaps[i].Print;

    // Check if game is over
    valid := 1;
    if Heaps[0].Stones = 0 then valid := valid and 1;
    if Heaps[1].Stones = 0 then valid := valid and 1;
    if Heaps[2].Stones = 0 then valid := valid and 1;
    if valid = 1 then
    begin
      WriteLn('Player ', turn + 1, ' wins!');
      Break;
    end;

    // Player's turn
    if turn = 0 then
    begin
      repeat
        Write('Enter heap index (0-2) and number of stones to take: ');
        ReadLn(heapIndex, move);
      until (heapIndex >= 0) and (heapIndex <= 2) and (move >= 1) and (move <= Heaps[heapIndex].Stones);
    end
    else // Computer's turn
    begin
      heapIndex := 0;
      while heapIndex < 0 or heapIndex > 2 do
        heapIndex := Random(3);
      move := Random(Heaps[heapIndex].Stones) + 1;
      WriteLn('Computer takes ', move, ' stones from heap ', heapIndex);
    end;

    Heaps[heapIndex].Stones := Heaps[heapIndex].Stones - move;
    turn := 1 - turn;
  end;
end.
