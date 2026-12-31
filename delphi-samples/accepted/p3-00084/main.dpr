program VowelCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TVowelSet = set of Char;

const
  Vowels: TVowelSet = ['A', 'E', 'I', 'O', 'U', 'a', 'e', 'i', 'o', 'u'];

var
  S: string;
  Count: Integer;
begin
  S := 'Hello World';
  Count := 0;
  for var I := 1 to Length(S) do
  begin
    if S[I] in Vowels then
      Inc(Count);
  end;
  WriteLn(Count);
end.
