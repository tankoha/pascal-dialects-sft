program TicTacToe;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMoves = TList<string>;
  TBoard = record
    Grid: array[0..2, 0..2] of Char;
    procedure Print;
  end;

procedure TBoard.Print;
var
  I, J: Integer;
begin
  for I := 0 to 2 do
  begin
    for J := 0 to 2 do
      Write(Grid[I, J], ' ');
    WriteLn;
  end;
end;

var
  Board: TBoard;
  Moves: TMoves;
  Move: string;
  I, J: Integer;
begin
  // Initialize board
  for I := 0 to 2 do
    for J := 0 to 2 do
      Board.Grid[I, J] := ' ';

  // Add moves
  Moves := TMoves.Create;
  try
    Moves.Add('X');
    Moves.Add('O');
    Moves.Add('X');
    Moves.Add('O');
    Moves.Add('X');
    Moves.Add('O');
    Moves.Add('X');
    Moves.Add('O');
    Moves.Add('X');

    // Print moves
    for Move in Moves do
      Write(Move, ' ');
    WriteLn;

    // Print board
    Board.Print;
  finally
    Moves.Free;
  end;
end.
