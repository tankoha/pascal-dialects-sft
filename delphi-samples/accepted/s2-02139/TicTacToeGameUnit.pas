unit TicTacToeGameUnit;

interface

uses
  System.SysUtils, System.Classes;

type
  ITicTacToe = interface
    ['{97F34231-1234-4567-89AB-CDEF12345678}']
    procedure PlaceMark(Row, Col: Integer; Mark: Char);
    function CheckWin: Boolean;
    procedure DisplayBoard;
  end;

  TicTacToeGame = class(TInterfacedObject, ITicTacToe)
  private
    FBoard: array[0..2, 0..2] of Char;
    function IsWin(Row, Col: Integer; Mark: Char): Boolean;
  public
    constructor Create;
    procedure PlaceMark(Row, Col: Integer; Mark: Char);
    function CheckWin: Boolean;
    procedure DisplayBoard;
  end;

implementation

{ TicTacToeGame }

constructor TicTacToeGame.Create;
begin
  inherited Create;
  for var Row := 0 to 2 do
    for var Col := 0 to 2 do
      FBoard[Row, Col] := ' ';
end;

procedure TicTacToeGame.PlaceMark(Row, Col: Integer; Mark: Char);
begin
  if (Row >= 0) and (Row <= 2) and (Col >= 0) and (Col <= 2) and (FBoard[Row, Col] = ' ') then
    FBoard[Row, Col] := Mark;
end;

function TicTacToeGame.IsWin(Row, Col: Integer; Mark: Char): Boolean;
begin
  // Check row
  Result := (FBoard[Row, 0] = Mark) and (FBoard[Row, 1] = Mark) and (FBoard[Row, 2] = Mark);
  // Check column
  Result := Result or ((FBoard[0, Col] = Mark) and (FBoard[1, Col] = Mark) and (FBoard[2, Col] = Mark));
  // Check diagonals
  Result := Result or ((Row = Col) and (FBoard[0, 0] = Mark) and (FBoard[1, 1] = Mark) and (FBoard[2, 2] = Mark));
  Result := Result or ((Row + Col = 2) and (FBoard[0, 2] = Mark) and (FBoard[1, 1] = Mark) and (FBoard[2, 0] = Mark));
end;

function TicTacToeGame.CheckWin: Boolean;
begin
  Result := False;
  for var Row := 0 to 2 do
    for var Col := 0 to 2 do
      if FBoard[Row, Col] <> ' ' then
        Result := Result or IsWin(Row, Col, FBoard[Row, Col]);
end;

procedure TicTacToeGame.DisplayBoard;
begin
  for var Row := 0 to 2 do
  begin
    for var Col := 0 to 2 do
      Write(FBoard[Row, Col]);
    Writeln;
  end;
end;

end.
