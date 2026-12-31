program PalindromeChecker;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function RemovePunctuation(const S: string): string;
var
  I: Integer;
  ResultStr: string;
begin
  ResultStr := '';
  for I := 1 to Length(S) do
  begin
    if not (S[I] in [' ', '.', ',', '!', '?', ':', ';', '-', '''', '"']) then
      ResultStr := ResultStr + S[I];
  end;
  Result := ResultStr;
end;

function IsPalindrome(const S: string): Boolean;
var
  Cleaned: string;
  I: Integer;
begin
  Cleaned := RemovePunctuation(S).ToLower;
  Result := True;
  for I := 1 to Length(Cleaned) div 2 do
  begin
    if Cleaned[I] <> Cleaned[Length(Cleaned) - I + 1] then
    begin
      Result := False;
      Break;
    end;
  end;
end;

var
  Input: string;
begin
  Input := 'Hello, World!';
  if IsPalindrome(Input) then
    Writeln('Yes')
  else
    Writeln('No');
end.
