unit TicTacToe;

interface

type
  TBoard = record
    Cells: array[1..3, 1..3] of Char;
    procedure Clear;
    function IsFull: Boolean;
    function HasWinner: Boolean;
    function GetWinner: Char;
  end;

procedure PrintBoard(const B: TBoard);

implementation

procedure TBoard.Clear;
var
  I, J: Integer;
begin
  for I := 1 to 3 do
    for J := 1 to 3 do
      Cells[I, J] := ' ';
end;

function TBoard.IsFull: Boolean;
var
  I, J: Integer;
begin
  Result := True;
  for I := 1 to 3 do
    for J := 1 to 3 do
      if Cells[I, J] = ' ' then
      begin
        Result := False;
        Exit;
      end;
end;

function TBoard.HasWinner: Boolean;
var
  I, J: Integer;
begin
  Result := False;
  // Check rows
  for I := 1 to 3 do
    if (Cells[I, 1] <> ' ' ) and (Cells[I, 1] = Cells[I, 2]) and (Cells[I, 2] = Cells[I, 3]) then
      Result := True;
  // Check columns
  for J := 1 to 3 do
    if (Cells[1, J] <> ' ') and (Cells[1, J] = Cells[2, J]) and (Cells[2, J] = Cells[3, J]) then
      Result := True;
  // Check diagonals
  if (Cells[1, 1] <> ' ') and (Cells[1, 1] = Cells[2, 2]) and (Cells[2, 2] = Cells[3, 3]) then
    Result := True;
  if (Cells[1, 3] <> ' ') and (Cells[1, 3] = Cells[2, 2]) and (Cells[2, 2] = Cells[3, 1]) then
    Result := True;
end;

function TBoard.GetWinner: Char;
var
  I, J: Integer;
begin
  Result := ' ';
  // Check rows
  for I := 1 to 3 do
    if (Cells[I, 1] <> ' ') and (Cells[I, 1] = Cells[I, 2]) and (Cells[I, 2] = Cells[I, 3]) then
    begin
      Result := Cells[I, 1];
      Exit;
    end;
  // Check columns
  for J := 1 to 3 do
    if (Cells[1, J] <> ' ') and (Cells[1, J] = Cells[2, J]) and (Cells[2, J] = Cells[3, J]) then
    begin
      Result := Cells[1, J];
      Exit;
    end;
  // Check diagonals
  if (Cells[1, 1] <> ' ') and (Cells[1, 1] = Cells[2, 2]) and (Cells[2, 2] = Cells[3, 3]) then
    Result := Cells[1, 1];
  if (Cells[1, 3] <> ' ') and (Cells[1, 3] = Cells[2, 2]) and (Cells[2, 2] = Cells[3, 1]) then
    Result := Cells[1, 3];
end;

procedure PrintBoard(const B: TBoard);
var
  I, J: Integer;
begin
  for I := 1 to 3 do
  begin
    for J := 1 to 3 do
      Write(B.Cells[I, J], ' ');
    Writeln;
  end;
end;

end.
