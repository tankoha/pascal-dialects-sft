program CountVowels;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TVowelSet = set of Char;

const
  Vowels: TVowelSet = ['a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U'];

var
  S: string;
  Count: Integer;
  Ch: Char;
begin
  S := 'Hello World';
  Count := 0;
  for var i := 1 to Length(S) do
  begin
    Ch := S[i];
    if Ch in Vowels then
      Inc(Count);
  end;
  WriteLn(Count);
end.
