program CountAWords;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  InputLine: string;
  Words: TArray<string>;
  Count: Integer;
  i: Integer;
begin
  ReadLn(InputLine);
  Words := InputLine.Split([' '], 0);
  Count := 0;
  for i := 0 to High(Words) do
    if Length(Words[i]) > 0 and (Words[i][1] = 'a' or Words[i][1] = 'A') then
      Inc(Count);
  Writeln(Count);
end.
