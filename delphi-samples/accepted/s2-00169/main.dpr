program TicTacToeGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TTicTacToe = class
  private
    FBoard: array[0..2, 0..2] of Char;
    FCurrentPlayer: Char;
    function IsWin: Boolean;
  public
    constructor Create;
    procedure MakeMove(Row, Col: Integer; Player: Char);
    procedure PrintBoard;
    property CurrentPlayer: Char read FCurrentPlayer write FCurrentPlayer;
  end;

{ TTicTacToe }

constructor TTicTacToe.Create;
begin
  FCurrentPlayer := 'X';
  for var i := 0 to 2 do
    for var j := 0 to 2 do
      FBoard[i, j] := ' ';
end;

procedure TTicTacToe.MakeMove(Row, Col: Integer; Player: Char);
begin
  if (Row in [0..2]) and (Col in [0..2]) and (FBoard[Row, Col] = ' ') then
    FBoard[Row, Col] := Player;
  FCurrentPlayer := if Player = 'X' then 'O' else 'X';
end;

function TTicTacToe.IsWin: Boolean;
var
  i: Integer;
begin
  // Check rows and columns
  for i := 0 to 2 do
  begin
    if (FBoard[i, 0] <> ' ') and (FBoard[i, 0] = FBoard[i, 1]) and (FBoard[i, 1] = FBoard[i, 2]) then
      Exit(True);
    if (FBoard[0, i] <> ' ') and (FBoard[0, i] = FBoard[1, i]) and (FBoard[1, i] = FBoard[2, i]) then
      Exit(True);
  end;
  // Check diagonals
  if (FBoard[0, 0] <> ' ') and (FBoard[0, 0] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 2]) then
    Exit(True);
  if (FBoard[0, 2] <> ' ') and (FBoard[0, 2] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 0]) then
    Exit(True);
  Result := False;
end;

procedure TTicTacToe.PrintBoard;
var
  i, j: Integer;
begin
  for i := 0 to 2 do
  begin
    for j := 0 to 2 do
      Write(FBoard[i, j]);
    if i < 2 then
      Writeln;
  end;
  Writeln;
end;

var
  game: TTicTacToe;
begin
  game := TTicTacToe.Create;
  try
    // Predefined moves
    game.MakeMove(0, 0, 'X'); // X at (0,0)
    game.MakeMove(1, 1, 'O'); // O at (1,1)
    game.MakeMove(0, 1, 'X'); // X at (0,1)
    game.MakeMove(1, 0, 'O'); // O at (1,0)
    game.MakeMove(0, 2, 'X'); // X at (0,2)
    game.MakeMove(2, 0, 'O'); // O at (2,0)
    game.MakeMove(1, 2, 'X'); // X at (1,2)
    game.MakeMove(2, 1, 'O'); // O at (2,1)
    game.MakeMove(2, 2, 'X'); // X at (2,2)

    game.PrintBoard;
  finally
    game.Free;
  end;
end.
