program WordCounter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TWordCount = record
    Word: string;
    Count: Integer;
  end;

var
  words: array of string;
  wordCounts: TList<TWordCount>;
  i, j: Integer;
begin
  words := ['apple', 'banana', 'apple', 'orange', 'banana', 'apple'];
  wordCounts := TList<TWordCount>.Create;
  try
    for i := Low(words) to High(words) do
    begin
      var found := False;
      for j := 0 to wordCounts.Count - 1 do
      begin
        if wordCounts[j].Word = words[i] then
        begin
          var entry := wordCounts[j];
          entry.Count := entry.Count + 1;
          wordCounts[j] := entry;
          found := True;
          Break;
        end;
      end;
      if not found then
      begin
        var newEntry: TWordCount;
        newEntry.Word := words[i];
        newEntry.Count := 1;
        wordCounts.Add(newEntry);
      end;
    end;

    for j := 0 to wordCounts.Count - 1 do
      Writeln(wordCounts[j].Word + ': ' + wordCounts[j].Count.ToString);
  finally
    wordCounts.Free;
  end;
end.
