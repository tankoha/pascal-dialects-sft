program TicTacToe;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTicTacToeBoard = record
    board: array[0..2, 0..2] of char;
  end;

function DetermineWinner(const board: TTicTacToeBoard): char;
var
  i, j: Integer;
begin
  Result := ' ';
  // Check rows
  for i := 0 to 2 do
    if (board.board[i, 0] <> ' ') and (board.board[i, 0] = board.board[i, 1]) and (board.board[i, 1] = board.board[i, 2]) then
      Result := board.board[i, 0];
  // Check columns
  for j := 0 to 2 do
    if (board.board[0, j] <> ' ') and (board.board[0, j] = board.board[1, j]) and (board.board[1, j] = board.board[2, j]) then
      Result := board.board[0, j];
  // Check diagonals
  if (board.board[0, 0] <> ' ') and (board.board[0, 0] = board.board[1, 1]) and (board.board[1, 1] = board.board[2, 2]) then
    Result := board.board[0, 0];
  if (board.board[0, 2] <> ' ') and (board.board[0, 2] = board.board[1, 1]) and (board.board[1, 1] = board.board[2, 0]) then
    Result := board.board[0, 2];
end;

var
  board: TTicTacToeBoard;
begin
  board.board[0, 0] := 'X'; board.board[0, 1] := 'O'; board.board[0, 2] := 'X';
  board.board[1, 0] := 'O'; board.board[1, 1] := 'X'; board.board[1, 2] := 'O';
  board.board[2, 0] := 'X'; board.board[2, 1] := 'O'; board.board[2, 2] := ' ';
  Writeln(DetermineWinner(board));
end.
