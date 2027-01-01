program NimGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNimMove = record
    Heap: Integer;
    Stones: Integer;
  end;

var
  heap1, heap2: Integer;
  totalXor: Integer;
  move: TNimMove;
  winner: string;
begin
  heap1 := 3;
  heap2 := 3;

  totalXor := heap1 xor heap2;

  if totalXor = 0 then
  begin
    Writeln('Player 1 wins immediately (no moves left)');
    Exit;
  end;

  if (heap1 and totalXor) = totalXor then
  begin
    move.Heap := 1;
    move.Stones := heap1 - (heap1 xor totalXor);
  end
  else
  begin
    move.Heap := 2;
    move.Stones := heap2 - (heap2 xor totalXor);
  end;

  heap1 := if move.Heap = 1 then heap1 - move.Stones else heap1;
  heap2 := if move.Heap = 2 then heap2 - move.Stones else heap2;

  totalXor := heap1 xor heap2;

  if totalXor = 0 then
    winner := 'Player 1'
  else
    winner := 'Player 2';

  Writeln('Initial heaps: ', heap1, ', ', heap2);
  Writeln('Player 1 takes ', move.Stones, ' stones from heap ', move.Heap);
  Writeln('Heaps after move: ', heap1, ', ', heap2);
  Writeln('Winner: ', winner);
end.
