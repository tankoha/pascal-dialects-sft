program Game;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IGame = interface
    procedure Play;
  end;

  TGameException = class(Exception);

  TGame = class(TInterfacedObject, IGame)
  public
    procedure Play;
  end;

procedure TGame.Play;
begin
  Writeln('Playing the game...');
  raise TGameException.Create('Game over!');
end;

var
  Game: IGame;
begin
  Game := TGame.Create;
  try
    Game.Play;
  except
    on E: TGameException do
      Writeln('Caught exception: ', E.Message);
  end;
end.
