program VowelCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TVowelSet = set of Char;

var
  S: string;
  Vowels: TVowelSet;
  CountA, CountE, CountI, CountO, CountU: Integer;
begin
  S := 'The quick brown fox jumps over the lazy dog';
  Vowels := ['A', 'E', 'I', 'O', 'U', 'a', 'e', 'i', 'o', 'u'];

  CountA := 0; CountE := 0; CountI := 0; CountO := 0; CountU := 0;

  for var I := 1 to Length(S) do
  begin
    case S[I] of
      'A', 'a': Inc(CountA);
      'E', 'e': Inc(CountE);
      'I', 'i': Inc(CountI);
      'O', 'o': Inc(CountO);
      'U', 'u': Inc(CountU);
    end;
  end;

  Writeln('a: ', CountA);
  Writeln('e: ', CountE);
  Writeln('i: ', CountI);
  Writeln('o: ', CountO);
  Writeln('u: ', CountU);
end.
