unit TicTacToeBoard;

interface

type
  TTicTacToeBoard<T> = record
  private
    FBoard: array[0..2, 0..2] of T;
  public
    procedure PlaceMark(X, Y: Integer; Mark: T);
    function IsEmpty(X, Y: Integer): Boolean;
    function HasWinner: Boolean;
  end;

implementation

{ TTicTacToeBoard<T> }

procedure TTicTacToeBoard<T>.PlaceMark(X, Y: Integer; Mark: T);
begin
  if (X in [0..2]) and (Y in [0..2]) then
    FBoard[X, Y] := Mark;
end;

function TTicTacToeBoard<T>.IsEmpty(X, Y: Integer): Boolean;
begin
  Result := FBoard[X, Y] = Default(T);
end;

function TTicTacToeBoard<T>.HasWinner: Boolean;
var
  i: Integer;
begin
  // Check rows
  for i := 0 to 2 do
    if (FBoard[i, 0] <> Default(T)) and (FBoard[i, 0] = FBoard[i, 1]) and (FBoard[i, 1] = FBoard[i, 2]) then
      Exit(True);

  // Check columns
  for i := 0 to 2 do
    if (FBoard[0, i] <> Default(T)) and (FBoard[0, i] = FBoard[1, i]) and (FBoard[1, i] = FBoard[2, i]) then
      Exit(True);

  // Check diagonals
  if (FBoard[0, 0] <> Default(T)) and (FBoard[0, 0] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 2]) then
    Exit(True);
  if (FBoard[0, 2] <> Default(T)) and (FBoard[0, 2] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 0]) then
    Exit(True);

  Result := False;
end;

end.
