program WordAndLetterCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.StrUtils;

var
  S: string;
  words: TArray<string>;
  wordCount, letterCount: Integer;
begin
  wordCount := 0;
  letterCount := 0;
  while not Eof do
  begin
    ReadLn(S);
    words := S.Split([' '], TSplitOptions.soRemoveEmptyEntries);
    wordCount := wordCount + Length(words);
    for var word in words do
      letterCount := letterCount + Length(word);
  end;
  WriteLn('Total words: ', wordCount);
  WriteLn('Total letters: ', letterCount);
end.
