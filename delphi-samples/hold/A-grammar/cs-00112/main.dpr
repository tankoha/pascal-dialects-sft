program ParseAndSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.StrUtils;

type
  TTokenList = TList<string>;

function Split(const S: string; const Delimiters: string): TTokenList;
var
  Tokens: TTokenList;
  Pos: Integer;
  Temp: string;
  NextPos: Integer;
begin
  Tokens := TTokenList.Create;
  try
    Temp := S;
    Pos := 1;
    while Pos <= Length(Temp) do
    begin
      if Pos > 1 then
        Delete(Temp, 1, Pos - 1);
      NextPos := Pos(Temp, ' ');
      if NextPos = 0 then
        NextPos := Pos(Temp, ',');
      if NextPos = 0 then
      begin
        Tokens.Add(Temp);
        Break;
      end;
      Tokens.Add(Copy(Temp, 1, NextPos - 1));
      Delete(Temp, 1, NextPos);
    end;
  finally
    Result := Tokens;
  end;
end;

function Sum(const Tokens: TTokenList): Integer;
var
  I: Integer;
  Token: string;
begin
  Result := 0;
  for I := 0 to Tokens.Count - 1 do
  begin
    Token := Tokens[I];
    if Token <> '' then
      Result := Result + StrToInt(Token);
  end;
end;

var
  Input: string;
  Tokens: TTokenList;
begin
  Input := '1, 2 3, 4, 5';
  Tokens := Split(Input, ', ');
  try
    Writeln(Sum(Tokens));
  finally
    Tokens.Free;
  end;
end.
