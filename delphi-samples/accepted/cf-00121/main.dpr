program VoteCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TBallot = class
  private
    FVotes: TDictionary<Integer, Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Vote(Candidate: Integer);
    function VotesFor(Candidate: Integer): Integer;
  end;

{ TBallot }

constructor TBallot.Create;
begin
  FVotes := TDictionary<Integer, Integer>.Create;
end;

destructor TBallot.Destroy;
begin
  FVotes.Free;
  inherited;
end;

procedure TBallot.Vote(Candidate: Integer);
begin
  if FVotes.ContainsKey(Candidate) then
    FVotes[Candidate] := FVotes[Candidate] + 1
  else
    FVotes.Add(Candidate, 1);
end;

function TBallot.VotesFor(Candidate: Integer): Integer;
begin
  Result := 0;
  if FVotes.ContainsKey(Candidate) then
    Result := FVotes[Candidate];
end;

var
  Ballot: TBallot;
  Candidate: Integer;
  MaxVotes: Integer;
  Winner: Integer;
begin
  Ballot := TBallot.Create;
  try
    for var i := 1 to 6 do
    begin
      ReadLn(Candidate);
      Ballot.Vote(Candidate);
    end;

    for Candidate := 1 to 3 do
      Writeln('Candidate ', Candidate, ': ', Ballot.VotesFor(Candidate));

    MaxVotes := Ballot.VotesFor(1);
    Winner := 1;
    if Ballot.VotesFor(2) > MaxVotes then
    begin
      MaxVotes := Ballot.VotesFor(2);
      Winner := 2;
    end;
    if Ballot.VotesFor(3) > MaxVotes then
      Winner := 3;

    Writeln('Winner: ', Winner);
  finally
    Ballot.Free;
  end;
end.
