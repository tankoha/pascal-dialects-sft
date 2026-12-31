program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  GameItem = class
  public
    function Defeats: TList<string>; virtual;
  end;

  Rock = class(GameItem)
  public
    function Defeats: TList<string>; override;
  end;

  Paper = class(GameItem)
  public
    function Defeats: TList<string>; override;
  end;

  Scissors = class(GameItem)
  public
    function Defeats: TList<string>; override;
  end;

{ GameItem }

function GameItem.Defeats: TList<string>;
begin
  Result := TList<string>.Create;
end;

{ Rock }

function Rock.Defeats: TList<string>;
begin
  Result := TList<string>.Create;
  Result.Add('Scissors');
end;

{ Paper }

function Paper.Defeats: TList<string>;
begin
  Result := TList<string>.Create;
  Result.Add('Rock');
end;

{ Scissors }

function Scissors.Defeats: TList<string>;
begin
  Result := TList<string>.Create;
  Result.Add('Paper');
end;

var
  items: TList<GameItem>;
  currentItem: GameItem;
  defeatedItems: TList<string>;
begin
  items := TList<GameItem>.Create;
  try
    items.Add(Rock.Create);
    items.Add(Paper.Create);
    items.Add(Scissors.Create);

    for var i := 0 to items.Count - 1 do
    begin
      currentItem := items[i];
      defeatedItems := currentItem.Defeats;
      try
        Write(currentItem.ClassName, ' defeats ');
        for var j := 0 to defeatedItems.Count - 1 do
        begin
          if j > 0 then
            Write(', ');
          Write(defeatedItems[j]);
        end;
        Writeln;
      finally
        defeatedItems.Free;
        currentItem.Free;
      end;
    end;
  finally
    items.Free;
  end;
end.
