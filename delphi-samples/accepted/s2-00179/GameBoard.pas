unit GameBoard;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TBoardCell = record
    Value: Char;
    IsEmpty: Boolean;
  end;

  TGameBoard = class
  private
    FBoard: array of array of TBoardCell;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure Initialize;
    procedure Place(Value: Char; Row, Col: Integer);
    function IsFull: Boolean;
    function GetCell(Row, Col: Integer): TBoardCell;
  end;

implementation

{ TGameBoard }

constructor TGameBoard.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FBoard, FRows, FCols);
  Initialize;
end;

destructor TGameBoard.Destroy;
begin
  // No dynamic memory to free
end;

procedure TGameBoard.Initialize;
var
  R, C: Integer;
begin
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      FBoard[R, C].IsEmpty := True;
end;

procedure TGameBoard.Place(Value: Char; Row, Col: Integer);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FBoard[Row, Col].Value := Value;
end;

function TGameBoard.IsFull: Boolean;
var
  R, C: Integer;
begin
  Result := True;
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      if FBoard[R, C].IsEmpty then
      begin
        Result := False;
        Exit;
      end;
end;

function TGameBoard.GetCell(Row, Col: Integer): TBoardCell;
begin
  Result := FBoard[Row, Col];
end;

end.
