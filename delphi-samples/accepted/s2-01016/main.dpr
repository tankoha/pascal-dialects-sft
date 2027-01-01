program TextAnalyzerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  TextAnalyzer = class
  public
    function CountWords(const Text: string): Integer;
    function GetLongestWord(const Text: string): string;
  end;

function TextAnalyzer.CountWords(const Text: string): Integer;
var
  Words: TList<string>;
  Word: string;
begin
  Words := TList<string>.Create;
  try
    Word := '';
    for var i := 1 to Length(Text) do
    begin
      if Text[i] in ['A'..'Z', 'a'..'z'] then
        Word := Word + Text[i]
      else
      begin
        if Word <> '' then
        begin
          Words.Add(Word);
          Word := '';
        end;
      end;
    end;
    if Word <> '' then
      Words.Add(Word);
    Result := Words.Count;
  finally
    Words.Free;
  end;
end;

function TextAnalyzer.GetLongestWord(const Text: string): string;
var
  Words: TList<string>;
  Word: string;
begin
  Words := TList<string>.Create;
  try
    Word := '';
    for var i := 1 to Length(Text) do
    begin
      if Text[i] in ['A'..'Z', 'a'..'z'] then
        Word := Word + Text[i]
      else
      begin
        if Word <> '' then
        begin
          Words.Add(Word);
          Word := '';
        end;
      end;
    end;
    if Word <> '' then
      Words.Add(Word);

    if Words.Count = 0 then
      Result := ''
    else
    begin
      Words.Sort(TComparer<string>.Construct(
        function(const A, B: string): Integer
        begin
          if Length(A) < Length(B) then Result := -1
          else if Length(A) > Length(B) then Result := 1
          else Result := 0;
        end));
      Result := Words[Words.Count - 1];
    end;
  finally
    Words.Free;
  end;
end;

var
  Analyzer: TextAnalyzer;
begin
  Analyzer := TextAnalyzer.Create;
  try
    Writeln('Word count: ', Analyzer.CountWords('Hello, world!'));
    Writeln('Longest word: ', Analyzer.GetLongestWord('Hello, world!'));
  finally
    Analyzer.Free;
  end;
end.
