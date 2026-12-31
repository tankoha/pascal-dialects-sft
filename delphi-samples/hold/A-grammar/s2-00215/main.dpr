program StringReverser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  StringUtils = record
  public
    class function Reverse(const S: string): string; static;
    class function ReverseWords(const S: string): string; static;
  end;

{ StringUtils }

class function StringUtils.Reverse(const S: string): string; static;
var
  I: Integer;
begin
  Result := '';
  for I := Length(S) downto 1 do
    Result := Result + S[I];
end;

class function StringUtils.ReverseWords(const S: string): string; static;
var
  Words: TStringList;
  I: Integer;
begin
  Words := TStringList.Create;
  try
    Words.Delimiter := ' ';
    Words.DelimitedText := S;
    Result := '';
    for I := Words.Count - 1 downto 0 do
      Result := Result + Words.Strings[I] + ' ';
    if Result <> '' then
      Delete(Result, Length(Result), 1);
  finally
    Words.Free;
  end;
end;

var
  Input: string;
begin
  Input := 'Delphi is fun';
  Writeln('Original: ', Input);
  Writeln('Reversed: ', StringUtils.Reverse(Input));
  Writeln('Reversed Words: ', StringUtils.ReverseWords(Input));
end.
