unit TicTacToeUnit;

interface

uses
  System.SysUtils, System.Classes;

type
  IPlayer = interface
    procedure MakeMove(Mark: Char; Row, Col: Integer);
  end;

  TTicTacToeGame = class(TInterfacedObject, IPlayer)
  private
    FOnMove: TNotifyEvent;
  public
    procedure MakeMove(Mark: Char; Row, Col: Integer);
    property OnMove: TNotifyEvent read FOnMove write FOnMove;
  end;

implementation

procedure TTicTacToeGame.MakeMove(Mark: Char; Row, Col: Integer);
begin
  if Assigned(FOnMove) then
    FOnMove(Self);
end;

end.
