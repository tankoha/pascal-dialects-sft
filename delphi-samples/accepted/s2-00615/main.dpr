program GameDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IGamePlayer = interface
    procedure MakeMove;
  end;

  TPlayer = class(TInterfacedObject, IGamePlayer)
  private
    FName: string;
  public
    constructor Create(AName: string);
    procedure MakeMove;
  end;

constructor TPlayer.Create(AName: string);
begin
  inherited Create;
  FName := AName;
end;

procedure TPlayer.MakeMove;
begin
  WriteLn(FName, ' makes a move');
end;

var
  Player: IGamePlayer;
begin
  try
    Player := TPlayer.Create('Alice');
    Player.MakeMove;
  finally
    // No explicit Free needed for interface reference to TInterfacedObject
  end;
end.
