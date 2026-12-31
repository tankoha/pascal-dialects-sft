program StringHelperDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Words: TList<string>;
  Word: string;
begin
  Words := TList<string>.Create;
  try
    Words.Add('Hello');
    Words.Add('World');
    Words.Add('Delphi');

    for var i := 0 to Words.Count - 1 do
    begin
      Word := Words[i];
      WriteLn(Word.ToUpper + ' has ' + IntToStr(Word.Length) + ' letters');
    end;
  finally
    Words.Free;
  end;
end.
