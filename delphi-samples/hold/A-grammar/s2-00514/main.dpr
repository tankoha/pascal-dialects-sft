program TicTacToe;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ITicTacToe = interface
    procedure Play(X, Y: Integer);
    function CheckWin: Boolean;
    procedure Reset;
    procedure PrintBoard;
  end;

  TTicTacToe = class(TInterfacedObject, ITicTacToe)
  private
    FBoard: array[0..2, 0..2] of Char;
    FCurrentPlayer: Char;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Play(X, Y: Integer);
    function CheckWin: Boolean;
    procedure Reset;
    procedure PrintBoard;
  end;

var
  Game: ITicTacToe;
begin
  Game := TTicTacToe.Create;
  try
    Game.Play(0, 0);
    Game.Play(1, 1);
    Game.Play(0, 1);
    Game.Play(2, 2);
    Game.Play(1, 0);
    Game.Play(0, 2);
    Game.PrintBoard;
    if Game.CheckWin then
      Writeln('Player ', TTicTacToe(Game).FCurrentPlayer, ' wins!')
    else
      Writeln('Game is a draw!');
  finally
    Game := nil;
  end;
end.

{ TTicTacToe }

constructor TTicTacToe.Create;
var
  I, J: Integer;
begin
  inherited;
  for I := 0 to 2 do
    for J := 0 to 2 do
      FBoard[I, J] := ' ';
  FCurrentPlayer := 'X';
end;

destructor TTicTacToe.Destroy;
begin
  inherited;
end;

procedure TTicTacToe.Play(X, Y: Integer);
begin
  try
    if (X < 0) or (X > 2) or (Y < 0) or (Y > 2) then
      raise Exception.Create('Out of bounds');
    if FBoard[X, Y] <> ' ' then
      raise Exception.Create('Cell already occupied');
    FBoard[X, Y] := FCurrentPlayer;
    FCurrentPlayer := if FCurrentPlayer = 'X' then 'O' else 'X';
  except
    on E: Exception do
      Writeln('Invalid move!');
  end;
end;

function TTicTacToe.CheckWin: Boolean;
var
  I: Integer;
begin
  Result := False;
  // Check rows
  for I := 0 to 2 do
    if (FBoard[I, 0] = FBoard[I, 1]) and (FBoard[I, 1] = FBoard[I, 2]) and (FBoard[I, 0] <> ' ') then
      Result := True;
  // Check columns
  for I := 0 to 2 do
    if (FBoard[0, I] = FBoard[1, I]) and (FBoard[1, I] = FBoard[2, I]) and (FBoard[0, I] <> ' ') then
      Result := True;
  // Check diagonals
  if (FBoard[0, 0] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 2]) and (FBoard[0, 0] <> ' ') then
    Result := True;
  if (FBoard[0, 2] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 0]) and (FBoard[0, 2] <> ' ') then
    Result := True;
end;

procedure TTicTacToe.Reset;
var
  I, J: Integer;
begin
  for I := 0 to 2 do
    for J := 0 to 2 do
      FBoard[I, J] := ' ';
  FCurrentPlayer := 'X';
end;

procedure TTicTacToe.PrintBoard;
var
  I, J: Integer;
begin
  for I := 0 to 2 do
  begin
    for J := 0 to 2 do
      Write(FBoard[I, J]);
    Writeln;
  end;
end;
