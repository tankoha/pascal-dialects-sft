program VowelCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  LineParser = class
    procedure Parse(const Text: string);
    procedure CountVowels(const Line: string);
  end;

var
  Parser: LineParser;

procedure LineParser.Parse(const Text: string);
var
  Lines: TStringList;
  i: Integer;
begin
  Lines := TStringList.Create;
  try
    Lines.Text := Text;
    for i := 0 to Lines.Count - 1 do
      CountVowels(Lines[i]);
  finally
    Lines.Free;
  end;
end;

procedure LineParser.CountVowels(const Line: string);
var
  VowelCount: Integer;
  i: Integer;
begin
  VowelCount := 0;
  for i := 1 to Length(Line) do
    if Pos(Line[i], 'aeiouAEIOU') > 0 then
      Inc(VowelCount);
  WriteLn(VowelCount);
end;

begin
  Parser := LineParser.Create;
  try
    Parser.Parse('Hello' + sLineBreak + 'World' + sLineBreak + 'Delphi');
  finally
    Parser.Free;
  end;
end.
