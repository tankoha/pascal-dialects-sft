program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TRPSMove = (rmRock, rmPaper, rmScissors);
  TRPSResult = (rrWin, rrLose, rrDraw);

  TRPSGame = class
  private
    FMoves: TList<TRPSMove>;
    FResults: TList<TRPSResult>;
  public
    constructor Create;
    procedure PlayRound(PlayerMove: TRPSMove; ComputerMove: TRPSMove);
    procedure PrintResults;
    destructor Destroy; override;
  end;

{ TRPSGame }

constructor TRPSGame.Create;
begin
  inherited;
  FMoves := TList<TRPSMove>.Create;
  FResults := TList<TRPSResult>.Create;
end;

procedure TRPSGame.PlayRound(PlayerMove: TRPSMove; ComputerMove: TRPSMove);
begin
  FMoves.Add(PlayerMove);
  FMoves.Add(ComputerMove);

  if (PlayerMove = ComputerMove) then
    FResults.Add(rrDraw)
  else if ((PlayerMove = rmRock) and (ComputerMove = rmScissors)) or
         ((PlayerMove = rmPaper) and (ComputerMove = rmRock)) or
         ((PlayerMove = rmScissors) and (ComputerMove = rmPaper)) then
    FResults.Add(rrWin)
  else
    FResults.Add(rrLose);
end;

procedure TRPSGame.PrintResults;
var
  i: Integer;
begin
  for i := 0 to FResults.Count - 1 do
    case FResults[i] of
      rrWin: Writeln('Win');
      rrLose: Writeln('Lose');
      rrDraw: Writeln('Draw');
    end;
end;

destructor TRPSGame.Destroy;
begin
  FMoves.Free;
  FResults.Free;
  inherited;
end;

var
  Game: TRPSGame;
begin
  Game := TRPSGame.Create;
  try
    // Fixed moves for demonstration
    Game.PlayRound(rmRock, rmScissors);
    Game.PlayRound(rmPaper, rmRock);
    Game.PlayRound(rmScissors, rmScissors);

    Game.PrintResults;
  finally
    Game.Free;
  end;
end.
