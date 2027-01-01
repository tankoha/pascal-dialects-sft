unit TicTacToe;

interface

uses
  System.SysUtils, System.Classes;

type
  TTicTacToe = class
  private
    FBoard: array[0..2, 0..2] of string;
    procedure InitializeBoard;
    function IsValidMove(const Row, Col: Integer): Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    function MakeMove(const Player: string; const Row, Col: Integer): Boolean;
    function CheckWinner: string;
    procedure DisplayBoard;
  end;

implementation

{ TTicTacToe }

constructor TTicTacToe.Create;
begin
  InitializeBoard;
end;

destructor TTicTacToe.Destroy;
begin
  inherited;
end;

procedure TTicTacToe.InitializeBoard;
var
  Row, Col: Integer;
begin
  for Row := 0 to 2 do
    for Col := 0 to 2 do
      FBoard[Row, Col] := ' ';
end;

function TTicTacToe.IsValidMove(const Row, Col: Integer): Boolean;
begin
  Result := (Row in [0..2]) and (Col in [0..2]) and (FBoard[Row, Col] = ' ');
end;

function TTicTacToe.MakeMove(const Player: string; const Row, Col: Integer): Boolean;
begin
  if not IsValidMove(Row, Col) then
    Exit(False);
  FBoard[Row, Col] := Player;
  Result := True;
end;

function TTicTacToe.CheckWinner: string;
var
  Row, Col: Integer;
begin
  // Check rows and columns
  for Row := 0 to 2 do
  begin
    if (FBoard[Row, 0] <> ' ') and (FBoard[Row, 0] = FBoard[Row, 1]) and (FBoard[Row, 1] = FBoard[Row, 2]) then
      Exit(FBoard[Row, 0]);
    if (FBoard[0, Row] <> ' ') and (FBoard[0, Row] = FBoard[1, Row]) and (FBoard[1, Row] = FBoard[2, Row]) then
      Exit(FBoard[0, Row]);
  end;
  // Check diagonals
  if (FBoard[0, 0] <> ' ') and (FBoard[0, 0] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 2]) then
    Exit(FBoard[0, 0]);
  if (FBoard[0, 2] <> ' ') and (FBoard[0, 2] = FBoard[1, 1]) and (FBoard[1, 1] = FBoard[2, 0]) then
    Exit(FBoard[0, 2]);
  Result := '';
end;

procedure TTicTacToe.DisplayBoard;
var
  Row: Integer;
  BoardStr: string;
begin
  for Row := 0 to 2 do
  begin
    BoardStr := '';
    BoardStr := BoardStr + FBoard[Row, 0] + '|' + FBoard[Row, 1] + '|' + FBoard[Row, 2];
    Writeln(BoardStr);
    if Row < 2 then
      Writeln('----');
  end;
end;

end.
