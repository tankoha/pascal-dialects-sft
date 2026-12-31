program ChessGame;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
  end;

  IGamePiece = interface
    function GetPosition: TPoint;
    procedure SetPosition(const NewPosition: TPoint);
    function Move(DeltaX, DeltaY: Integer): Boolean;
    function GetColor: string;
  end;

  TChessPiece = class(TInterfacedObject, IGamePiece)
  private
    FPosition: TPoint;
    FColor: string;
  public
    constructor Create(Color: string; X, Y: Integer);
    function GetPosition: TPoint;
    procedure SetPosition(const NewPosition: TPoint);
    function Move(DeltaX, DeltaY: Integer): Boolean;
    function GetColor: string;
  end;

  TChessBoard = class
  private
    FPieces: TList<IGamePiece>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddPiece(Piece: IGamePiece);
    procedure PrintBoard;
  end;

{ TChessPiece }

constructor TChessPiece.Create(Color: string; X, Y: Integer);
begin
  FColor := Color;
  FPosition.X := X;
  FPosition.Y := Y;
end;

function TChessPiece.GetPosition: TPoint;
begin
  Result := FPosition;
end;

procedure TChessPiece.SetPosition(const NewPosition: TPoint);
begin
  FPosition := NewPosition;
end;

function TChessPiece.Move(DeltaX, DeltaY: Integer): Boolean;
begin
  FPosition.X := FPosition.X + DeltaX;
  FPosition.Y := FPosition.Y + DeltaY;
  Result := True;
end;

function TChessPiece.GetColor: string;
begin
  Result := FColor;
end;

{ TChessBoard }

constructor TChessBoard.Create;
begin
  FPieces := TList<IGamePiece>.Create;
end;

destructor TChessBoard.Destroy;
begin
  FPieces.Free;
  inherited;
end;

procedure TChessBoard.AddPiece(Piece: IGamePiece);
begin
  FPieces.Add(Piece);
end;

procedure TChessBoard.PrintBoard;
var
  Piece: IGamePiece;
begin
  for var i := 0 to FPieces.Count - 1 do
  begin
    Piece := FPieces[i];
    with Piece.GetPosition do
      Writeln(Piece.GetPosition.X, ', ', Piece.GetPosition.Y, ' - ', Piece.GetColor);
  end;
end;

var
  Board: TChessBoard;
begin
  Board := TChessBoard.Create;
  try
    Board.AddPiece(TChessPiece.Create('White', 0, 0));
    Board.AddPiece(TChessPiece.Create('Black', 1, 1));
    Board.AddPiece(TChessPiece.Create('White', 2, 2));
    Board.PrintBoard;
  finally
    Board.Free;
  end;
end.
