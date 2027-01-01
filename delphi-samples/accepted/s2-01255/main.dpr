program WordSplitter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TWordList = TList<string>;

function SplitIntoWords(const Sentence: string): TWordList;
var
  Words: TWordList;
  CurrentWord: string;
begin
  Words := TWordList.Create;
  try
    CurrentWord := '';
    for var i := 1 to Length(Sentence) do
    begin
      if Sentence[i] in ['A'..'Z', 'a'..'z'] then
        CurrentWord := CurrentWord + Sentence[i]
      else
      begin
        if CurrentWord <> '' then
        begin
          Words.Add(UpperCase(CurrentWord));
          CurrentWord := '';
        end;
      end;
    end;
    if CurrentWord <> '' then
      Words.Add(UpperCase(CurrentWord));
    Result := Words;
  except
    Words.Free;
    raise;
  end;
end;

procedure Main;
var
  Sentence: string;
  Words: TWordList;
begin
  Sentence := 'Hello, world!';
  Words := SplitIntoWords(Sentence);
  try
    for var i := 0 to Words.Count - 1 do
      WriteLn(Words[i]);
  finally
    Words.Free;
  end;
end;

begin
  Main;
end.
