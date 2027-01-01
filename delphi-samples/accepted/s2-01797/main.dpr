program RockPaperScissors;
{$APPTYPE CONSOLE}

type
  TRPS = (Rock, Paper, Scissors);

  TPlayer = class
  public
    Name: string;
    Choice: TRPS;
    constructor Create(Name: string; Choice: TRPS);
    function ToString: string;
  end;

  TGame = class
  private
    fPlayers: array of TPlayer;
  public
    constructor Create(Players: array of TPlayer);
    function DetermineWinner: string;
  end;

constructor TPlayer.Create(Name: string; Choice: TRPS);
begin
  Self.Name := Name;
  Self.Choice := Choice;
end;

function TPlayer.ToString: string;
begin
  case Self.Choice of
    Rock: Result := 'Rock';
    Paper: Result := 'Paper';
    Scissors: Result := 'Scissors';
  end;
end;

constructor TGame.Create(Players: array of TPlayer);
begin
  SetLength(Self.fPlayers, Length(Players));
  for var i := 0 to High(Players) do
    Self.fPlayers[i] := Players[i];
end;

function TGame.DetermineWinner: string;
begin
  if fPlayers[0].Choice = fPlayers[1].Choice then
    Result := 'It is a tie!'
  else if (fPlayers[0].Choice = Rock) and (fPlayers[1].Choice = Scissors) or
         (fPlayers[0].Choice = Paper) and (fPlayers[1].Choice = Rock) or
         (fPlayers[0].Choice = Scissors) and (fPlayers[1].Choice = Paper) then
    Result := fPlayers[0].Name + ' wins!'
  else
    Result := fPlayers[1].Name + ' wins!';
end;

var
  p1, p2: TPlayer;
  game: TGame;
begin
  p1 := TPlayer.Create('Alice', Rock);
  try
    p2 := TPlayer.Create('Bob', Scissors);
    try
      game := TGame.Create([p1, p2]);
      try
        WriteLn(p1.Name, ' chose ', p1.ToString);
        WriteLn(p2.Name, ' chose ', p2.ToString);
        WriteLn(game.DetermineWinner);
      finally
        game.Free;
      end;
    finally
      p2.Free;
    end;
  finally
    p1.Free;
  end;
end.
