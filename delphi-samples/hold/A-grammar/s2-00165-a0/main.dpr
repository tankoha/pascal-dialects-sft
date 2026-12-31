program PalindromeChecker;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPunctuationHelper = class helper for string
  public
    function RemovePunctuation: string;
  end;

function TPunctuationHelper.RemovePunctuation: string;
var
  I: Integer;
  ResultStr: string;
begin
  ResultStr := '';
  for I := 1 to Length(Self) do
  begin
    if not (Self[I] in [' ', '.', ',', '!', '?', ':', ';', '-', '''', '"']) then
      ResultStr := ResultStr + Self[I];
  end;
  Result := ResultStr;
end;

function IsPalindrome(const S: string): Boolean;
var
  Cleaned: string;
  I: Integer;
begin
  Cleaned := S.RemovePunctuation.ToLower;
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
  ReadLn(Input);
  if IsPalindrome(Input) then
    Writeln('Yes')
  else
    Writeln('No');
end.
