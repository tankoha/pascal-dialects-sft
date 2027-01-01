program TestGameCore;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, GameCore;

type
  TSimpleGame = class(TInterfacedObject, IGame)
  public
    procedure Play(Result: TGameResult);
  end;

procedure TSimpleGame.Play(Result: TGameResult);
begin
  Writeln(Result());
end;

var
  Game: IGame;
begin
  Game := TSimpleGame.Create;
  Game.Play(
    function: string
    begin
      Result := 'Win';
    end
  );
end.
