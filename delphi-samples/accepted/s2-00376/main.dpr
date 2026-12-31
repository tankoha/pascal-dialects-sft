program StringAnalysis;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringList = TList<string>;

function FindShortest(strings: TStringList): string;
var
  shortest: string;
  i: Integer;
begin
  if strings.Count = 0 then
    Exit('');

  shortest := strings[0];
  for i := 1 to strings.Count - 1 do
  begin
    if strings[i].Length < shortest.Length then
      shortest := strings[i];
  end;
  Result := shortest;
end;

function FindLongest(strings: TStringList): string;
var
  longest: string;
  i: Integer;
begin
  if strings.Count = 0 then
    Exit('');

  longest := strings[0];
  for i := 1 to strings.Count - 1 do
  begin
    if strings[i].Length > longest.Length then
      longest := strings[i];
  end;
  Result := longest;
end;

function FindLongestCommonPrefix(strings: TStringList): string;
var
  prefix: string;
  i, j: Integer;
begin
  if strings.Count = 0 then
    Exit('');

  prefix := strings[0];
  for i := 1 to strings.Count - 1 do
  begin
    j := 0;
    while (j < prefix.Length) and (j < strings[i].Length) and (prefix[j] = strings[i][j]) do
      Inc(j);
    prefix := prefix.Substring(0, j);
    if prefix.Length = 0 then
      Break;
  end;

  if prefix.Length > 0 then
    Result := prefix
  else
    Result := 'no common prefix';
end;

var
  words: TStringList;
  shortest, longest, prefix: string;
begin
  words := TStringList.Create;
  try
    words.Add('flower');
    words.Add('flow');
    words.Add('flight');

    shortest := FindShortest(words);
    longest := FindLongest(words);
    prefix := FindLongestCommonPrefix(words);

    Writeln('Shortest: ', shortest);
    Writeln('Longest: ', longest);
    Writeln('Prefix: ', prefix);
  finally
    words.Free;
  end;
end.
