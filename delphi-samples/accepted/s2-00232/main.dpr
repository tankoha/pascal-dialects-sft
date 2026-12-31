program LongestString;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

function LongestString(const Strings: TList<string>): string;
var
  Longest: string;
  CurrentLength, LongestLength: Integer;
  I: Integer;
begin
  if Strings.Count = 0 then
  begin
    Result := '';
    Exit;
  end;

  Longest := Strings[0];
  LongestLength := Length(Longest);

  for I := 1 to Strings.Count - 1 do
  begin
    CurrentLength := Length(Strings[I]);
    if CurrentLength > LongestLength then
    begin
      Longest := Strings[I];
      LongestLength := CurrentLength;
    end;
  end;

  Result := Longest;
end;

var
  Words: TList<string>;
begin
  Words := TList<string>.Create;
  try
    Words.Add('apple');
    Words.Add('banana');
    Words.Add('cherry');
    Words.Add('date');

    Writeln('The longest string is: ', LongestString(Words));
  finally
    Words.Free;
  end;
end.
