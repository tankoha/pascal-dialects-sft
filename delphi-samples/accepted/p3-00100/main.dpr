program TestSplitIntoLines;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, Utils;

var
  Lines: TList<string>;
  Text: string;
begin
  Text := 'First line' + sLineBreak + 'Second line' + sLineBreak + 'Third line';
  Lines := SplitIntoLines(Text);
  try
    for var i := 0 to Lines.Count - 1 do
      Writeln('Line ', i + 1, ': ', Lines[i]);
  finally
    Lines.Free;
  end;
end.
