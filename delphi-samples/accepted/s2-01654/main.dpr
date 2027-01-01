program VoteCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  InvalidVoteException = class(Exception);
  TVoteCounter = class
  private
    FVotes: array[1..5] of Integer;
  public
    constructor Create;
    procedure AddVote(Vote: Integer);
    procedure PrintResults;
  end;

constructor TVoteCounter.Create;
begin
  for var I := 1 to 5 do
    FVotes[I] := 0;
end;

procedure TVoteCounter.AddVote(Vote: Integer);
begin
  if (Vote < 1) or (Vote > 5) then
    raise InvalidVoteException.CreateFmt('Invalid vote: %d', [Vote]);
  Inc(FVotes[Vote]);
end;

procedure TVoteCounter.PrintResults;
begin
  for var I := 1 to 5 do
    Writeln(Format('Candidate %d: %d votes', [I, FVotes[I]]));
end;

var
  Counter: TVoteCounter;
  VoteStr: string;
  Vote: Integer;
begin
  Counter := TVoteCounter.Create;
  try
    while not Eof do
    begin
      ReadLn(VoteStr);
      if VoteStr = '' then
        Break;
      if not TryStrToInt(VoteStr, Vote) then
        Writeln(Format('Invalid vote: %s', [VoteStr]))
      else
      begin
        try
          Counter.AddVote(Vote);
        except
          on E: InvalidVoteException do
            Writeln(E.Message);
        end;
      end;
    end;
    Counter.PrintResults;
  finally
    Counter.Free;
  end;
end.
