program TicTacToe;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TGrid = array[0..2, 0..2] of Char;

  TicTacToeHelper = class
  public
    class function IsWin(const Grid: TGrid; Player: Char): Boolean;
  end;

  { TicTacToeHelper }

  class function TicTacToeHelper.IsWin(const Grid: TGrid; Player: Char): Boolean;
  var
    WinningRows: set of 0..2;
    WinningCols: set of 0..2;
    DiagonalsWin: Boolean;
  begin
    // Check rows
    for var Row := 0 to 2 do
    begin
      WinningRows := [];
      for var Col := 0 to 2 do
        if Grid[Row, Col] = Player then
          WinningRows := WinningRows + [Col];
      if WinningRows = [0, 1, 2] then
        Exit(True);
    end;

    // Check columns
    for var Col := 0 to 2 do
    begin
      WinningCols := [];
      for var Row := 0 to 2 do
        if Grid[Row, Col] = Player then
          WinningCols := WinningCols + [Row];
      if WinningCols = [0, 1, 2] then
        Exit(True);
    end;

    // Check diagonals
    DiagonalsWin := (Grid[0, 0] = Player) and (Grid[1, 1] = Player) and (Grid[2, 2] = Player);
    DiagonalsWin := DiagonalsWin or ((Grid[0, 2] = Player) and (Grid[1, 1] = Player) and (Grid[2, 0] = Player));
    Result := DiagonalsWin;
  end;

var
  Grid: TGrid;

begin
  // Initialize a sample grid (X wins)
  Grid[0, 0] := 'X'; Grid[0, 1] := 'O'; Grid[0, 2] := 'X';
  Grid[1, 0] := 'O'; Grid[1, 1] := 'X'; Grid[1, 2] := 'O';
  Grid[2, 0] := 'X'; Grid[2, 1] := 'O'; Grid[2, 2] := 'X';

  // Print the grid
  for var Row := 0 to 2 do
  begin
    for var Col := 0 to 2 do
    begin
      if Col > 0 then
        Write(' ');
      Write(Grid[Row, Col]);
    end;
    Writeln;
  end;

  if TicTacToeHelper.IsWin(Grid, 'X') then
    Writeln('Win')
  else
    Writeln('Lose');
end.
