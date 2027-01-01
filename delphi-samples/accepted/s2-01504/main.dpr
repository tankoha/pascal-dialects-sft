program TicTacToe;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Types;

type
  TBoard = array[1..3, 1..3] of string;

procedure PrintBoard(const Board: TBoard);
var
  i, j: Integer;
begin
  for i := 1 to 3 do
  begin
    for j := 1 to 3 do
    begin
      Write(Board[i, j]);
      if j < 3 then
        Write('|');
    end;
    Writeln;
    if i < 3 then
      Writeln('------');
  end;
end;

var
  Board: TBoard;
  i, j: Integer;
begin
  // Initialize the board with cell indices
  for i := 1 to 3 do
    for j := 1 to 3 do
      Board[i, j] := IntToStr(i) + IntToStr(j);

  // Print initial board
  Writeln('Initial board:');
  PrintBoard(Board);
  Writeln;

  // Place 'X' in the center
  Board[2, 2] := 'X';

  // Print updated board
  Writeln('Board after placing X in the center:');
  PrintBoard(Board);
end.
