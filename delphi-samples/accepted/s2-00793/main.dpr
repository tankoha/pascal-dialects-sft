program VoteCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

var
  votes: TList<Integer>;
  line: string;
  vote: Integer;
  counts: array[1..3] of Integer;
  i: Integer;
begin
  votes := TList<Integer>.Create;
  try
    while not Eof do
    begin
      ReadLn(line);
      if not TryStrToInt(line, vote) or (vote < 1) or (vote > 3) then
        Writeln('Invalid vote: ', line)
      else
        votes.Add(vote);
    end;

    for i := 1 to 3 do
      counts[i] := 0;

    for var v in votes do
      counts[v] := counts[v] + 1;

    Writeln('Candidate 1: ', counts[1]);
    Writeln('Candidate 2: ', counts[2]);
    Writeln('Candidate 3: ', counts[3]);
  finally
    votes.Free;
  end;
end.
