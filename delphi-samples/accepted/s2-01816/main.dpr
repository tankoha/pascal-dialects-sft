program WordCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Text: string;
  Words: TArray<string>;
  Total: Integer;
  DistinctWords: TDictionary<string, Boolean>;
begin
  Text := 'hello world hello universe';
  Words := Text.Split([' ']);
  Total := Length(Words);
  WriteLn('Total words: ', Total);

  DistinctWords := TDictionary<string, Boolean>.Create;
  try
    for var Word in Words do
      DistinctWords.AddOrSetValue(Word, True);
    WriteLn('Distinct words: ', DistinctWords.Count);
  finally
    DistinctWords.Free;
  end;
end.
