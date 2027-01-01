program CountFiveLetterWords;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Text: string;
  Words: TArray<string>;
  Count: Integer;
begin
  Text := 'hello world apple banana';
  Words := Text.Split([' ']);
  Count := 0;
  for var Word in Words do
    if Length(Word) = 5 then
      Inc(Count);
  WriteLn(Count);
end.
