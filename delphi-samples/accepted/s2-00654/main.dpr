program FindLongestWord;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TWord = record
    Text: string;
    Length: Integer;
  end;

var
  Words: TList<TWord>;
  Word: TWord;
  LongestWord: TWord;
begin
  Words := TList<TWord>.Create;
  try
    // Add words to the list
    Word.Text := 'hello'; Word.Length := Length(Word.Text); Words.Add(Word);
    Word.Text := 'world'; Word.Length := Length(Word.Text); Words.Add(Word);
    Word.Text := 'delphi'; Word.Length := Length(Word.Text); Words.Add(Word);
    Word.Text := 'programming'; Word.Length := Length(Word.Text); Words.Add(Word);

    // Print all words and their lengths
    for Word in Words do
      WriteLn(Word.Text, ' (', Word.Length, ')');

    // Find the longest word
    if Words.Count > 0 then
    begin
      LongestWord := Words[0];
      for Word in Words do
        if Word.Length > LongestWord.Length then
          LongestWord := Word;

      WriteLn('The longest word is: ', LongestWord.Text, ' (', LongestWord.Length, ')');
    end;

  finally
    Words.Free;
  end;
end.
