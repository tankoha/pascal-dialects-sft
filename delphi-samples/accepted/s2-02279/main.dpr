program GameBoardDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TGameBoard<T> = record
    Size: Integer;
    Board: array of array of T;
    procedure Initialize(Width, Height: Integer);
    function IsOccupied(Row, Col: Integer): Boolean;
    procedure MovePiece(FromRow, FromCol, ToRow, ToCol: Integer);
    procedure PrintBoard;
  end;

procedure TGameBoard<T>.Initialize(Width, Height: Integer);
var
  I, J: Integer;
begin
  Size := Width * Height;
  SetLength(Board, Width, Height);
  for I := 0 to Width - 1 do
    for J := 0 to Height - 1 do
      Board[I, J] := Default(T);
end;

function TGameBoard<T>.IsOccupied(Row, Col: Integer): Boolean;
begin
  Result := (Row >= 0) and (Row < Length(Board)) and (Col >= 0) and (Col < Length(Board[Row])) and (Board[Row, Col] <> Default(T));
end;

procedure TGameBoard<T>.MovePiece(FromRow, FromCol, ToRow, ToCol: Integer);
var
  Temp: T;
begin
  if IsOccupied(FromRow, FromCol) and not IsOccupied(ToRow, ToCol) then
  begin
    Temp := Board[FromRow, FromCol];
    Board[FromRow, FromCol] := Default(T);
    Board[ToRow, ToCol] := Temp;
  end;
end;

procedure TGameBoard<T>.PrintBoard;
var
  I, J: Integer;
begin
  for I := 0 to Length(Board) - 1 do
  begin
    for J := 0 to Length(Board[I]) - 1 do
      Write(Board[I, J]:5);
    Writeln;
  end;
end;

var
  Board: TGameBoard<Integer>;
  I: Integer;
begin
  Board.Initialize(3, 3);
  Board.Board[0, 0] := 1;
  Board.Board[1, 1] := 2;
  Board.Board[2, 2] := 3;

  Writeln('Initial board state:');
  Board.PrintBoard;
  Writeln;

  Board.MovePiece(0, 0, 0, 1);
  Writeln('After moving piece from (0,0) to (0,1):');
  Board.PrintBoard;
  Writeln;

  Board.MovePiece(1, 1, 1, 2);
  Writeln('After moving piece from (1,1) to (1,2):');
  Board.PrintBoard;
  Writeln;

  Board.MovePiece(2, 2, 2, 0);
  Writeln('After moving piece from (2,2) to (2,0):');
  Board.PrintBoard;
end.
