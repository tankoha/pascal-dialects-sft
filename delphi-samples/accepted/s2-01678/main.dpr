program ChessPiece;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IGamePiece = interface
    ['{C66C8632-7A25-4E1F-8C0C-1E39D6F5F46C}']
    procedure Move(X, Y: Integer);
    function CanMove(X, Y: Integer): Boolean;
  end;

  TChessPiece = class(TInterfacedObject, IGamePiece)
  private
    FColor: string;
  public
    constructor Create(Color: string);
    procedure Move(X, Y: Integer);
    function CanMove(X, Y: Integer): Boolean;
  end;

constructor TChessPiece.Create(Color: string);
begin
  FColor := Color;
end;

procedure TChessPiece.Move(X, Y: Integer);
begin
  if CanMove(X, Y) then
    WriteLn(FColor, ' piece moved to (', X, ', ', Y, ')')
  else
    WriteLn(FColor, ' piece cannot move to (', X, ', ', Y, ')');
end;

function TChessPiece.CanMove(X, Y: Integer): Boolean;
begin
  Result := (X >= 0) and (X <= 7) and (Y >= 0) and (Y <= 7);
end;

var
  Piece: IGamePiece;
begin
  Piece := TChessPiece.Create('White');
  try
    Piece.Move(2, 3);
    Piece.Move(8, 9);
  finally
    Piece := nil;
  end;
end.
