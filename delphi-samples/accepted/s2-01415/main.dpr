program GameStats;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPlayer = record
    Name: string;
    Score: Integer;
  end;

function CountWinners(const Players: TList<TPlayer>): Integer;
var
  TotalScore: Integer;
  WinnerCount: Integer;
  P: TPlayer;
begin
  TotalScore := 0;
  WinnerCount := 0;
  for P in Players do
    TotalScore := TotalScore + P.Score;

  for P in Players do
    if P.Score > TotalScore - P.Score then
      WinnerCount := WinnerCount + 1;

  Result := WinnerCount;
end;

var
  Players: TList<TPlayer>;
  P: TPlayer;
begin
  Players := TList<TPlayer>.Create;
  try
    P.Name := 'Alice'; P.Score := 10; Players.Add(P);
    P.Name := 'Bob'; P.Score := 20; Players.Add(P);
    P.Name := 'Charlie'; P.Score := 30; Players.Add(P);

    // Print player scores
    for P in Players do
      Writeln(P.Name, ': ', P.Score);

    // Count winners
    Writeln('Winners: ', CountWinners(Players));
  finally
    Players.Free;
  end;
end.
