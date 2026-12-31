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
var
  Words: TArray<string>;
  Longest: string;
  MaxLen: Integer;
  i: Integer;
begin
  Words := Sentence.Split([' ']);
  Longest := '';
  MaxLen := 0;
  for i := 0 to High(Words) do
  begin
    if Length(Words[i]) > MaxLen then
    begin
      MaxLen := Length(Words[i]);
      Longest := Words[i];
    end;
  end;
  Result := TPair<string, Integer>.Create(Longest, MaxLen);
end;

constructor TPair<A, B>.Create(const AFirst: A; const ASecond: B);
begin
  inherited Create;
  FFirst := AFirst;
  FSecond := ASecond;
end;

var
  P: TPair<string, Integer>;
  Longest: TPair<string, Integer>;
begin
  P := TPair<string, Integer>.Create('apple', 5);
  try
    WriteLn(P.First, ' ', P.Second);
    Longest := LongestWord('the quick brown foxes jumped home');
    WriteLn(Longest.First, ' ', Longest.Second);
  finally
    P.Free;
    Longest.Free;
  end;
end.
