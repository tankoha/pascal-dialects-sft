program SimpleGame;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IPlayer = interface
    procedure Move(Steps: Integer);
    function GetScore: Integer;
  end;

  TPlayer = class(TInterfacedObject, IPlayer)
  private
    FScore: Integer;
  public
    procedure Move(Steps: Integer);
    function GetScore: Integer;
  end;

  EInvalidMove = class(Exception)
  end;

procedure TPlayer.Move(Steps: Integer);
begin
  if Steps <= 0 then
    raise EInvalidMove.Create('Steps must be positive');
  FScore := FScore + Steps;
end;

function TPlayer.GetScore: Integer;
begin
  Result := FScore;
end;

var
  Player: IPlayer;
begin
  Player := TPlayer.Create;
  try
    Player.Move(5);
    WriteLn('Score: ', Player.GetScore);
    try
      Player.Move(-3);
    except
      on E: EInvalidMove do
        WriteLn('Invalid move: ', E.Message);
    end;
    Player.Move(10);
    WriteLn('Score: ', Player.GetScore);
  finally
    Player := nil;
  end;
end.
