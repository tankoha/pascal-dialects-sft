program PairDemo;
{$APPTYPE CONSOLE}
uses
  System.SysUtils;

type
  TPair<A, B> = class
  private
    FFirst: A;
    FSecond: B;
  public
    constructor Create(const AFirst: A; const ASecond: B);
    property First: A read FFirst;
    property Second: B read FSecond;
  end;

  function LongestWord(const Sentence: string): TPair<string, Integer>;

constructor TPair<A, B>.Create(const AFirst: A; const ASecond: B);
begin
  FFirst := AFirst;
  FSecond := ASecond;
end;

function LongestWord(const Sentence: string): TPair<string, Integer>;
var
  Words: TArray<string>;
  Longest: string;
  MaxLength: Integer;
  i: Integer;
begin
  Words := Sentence.Split([' ']);
  if Length(Words) = 0 then
  begin
    Result := TPair<string, Integer>.Create('', 0);
    Exit;
  end;

  Longest := Words[0];
  MaxLength := Length(Longest);
  for i := 1 to High(Words) do
  begin
    if Length(Words[i]) > MaxLength then
    begin
      Longest := Words[i];
      MaxLength := Length(Longest);
    end;
  end;
  Result := TPair<string, Integer>.Create(Longest, MaxLength);
end;

var
  P: TPair<string, Integer>;
  Sentence: string;
begin
  P := TPair<string, Integer>.Create('apple', 5);
  try
    WriteLn(P.First, ' ', P.Second);
  finally
    P.Free;
  end;

  Sentence := 'the quick brown foxes jumped home';
  P := LongestWord(Sentence);
  try
    WriteLn(P.First, ' ', P.Second);
  finally
    P.Free;
  end;
end.
