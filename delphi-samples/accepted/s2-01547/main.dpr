program TicTacToe;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TPlayer = (X, O, Empty);
  TBoard<T> = record
    Cells: array[0..2, 0..2] of T;
    procedure Print;
  end;

procedure TBoard<T>.Print;
var
  Row, Col: Integer;
begin
  for Row := 0 to 2 do
  begin
    for Col := 0 to 2 do
    begin
      if Cells[Row, Col] = X then
        Write('X')
      else if Cells[Row, Col] = O then
        Write('O')
      else
        Write('-');
      if Col < 2 then Write('|');
    end;
    Writeln;
  end;
end;

var
  Board: TBoard<TPlayer>;
  Row, Col: Integer;
begin
  // Initialize board with empty cells
  for Row := 0 to 2 do
    for Col := 0 to 2 do
      Board.Cells[Row, Col] := TPlayer.Empty;

  // Print the board
  Board.Print;
end.
