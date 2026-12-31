program BallotCounter;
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
  if FVotes.ContainsKey(Candidate) then
    Result := FVotes[Candidate]
  else
    Result := 0;
end;

var
  Ballot: TBallot;
  Candidate: Integer;
begin
  Ballot := TBallot.Create;
  try
    for var I := 1 to 6 do
    begin
      ReadLn(Candidate);
      Ballot.Vote(Candidate);
    end;

    for var I := 1 to 3 do
      WriteLn('Candidate ', I, ': ', Ballot.VotesFor(I));

    Write('Winner: ');
    if (Ballot.VotesFor(1) > Ballot.VotesFor(2)) and
       (Ballot.VotesFor(1) > Ballot.VotesFor(3)) then
      WriteLn(1)
    else if (Ballot.VotesFor(2) > Ballot.VotesFor(1)) and
           (Ballot.VotesFor(2) > Ballot.VotesFor(3)) then
      WriteLn(2)
    else
      WriteLn(3);
  finally
    Ballot.Free;
  end;
end.
