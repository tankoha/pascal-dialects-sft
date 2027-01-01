program TestTokenParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, TokenParser;

var
  Keywords: TStringList;
  Tokens: TList<TToken>;
  Token: TToken;
begin
  Keywords := TStringList.Create;
  try
    Keywords.Add('if');
    Keywords.Add('then');
    Keywords.Add('else');

    Tokens := TTokenParser.ParseTokens('if x then y else z', Keywords);
    try
      for Token in Tokens do
        Writeln(Format('Token: %s, IsKeyword: %s', [
          Token.Text,
          BoolToStr(Token.IsKeyword, True)
        ]));
    finally
      Tokens.Free;
    end;
  finally
    Keywords.Free;
  end;
end.
