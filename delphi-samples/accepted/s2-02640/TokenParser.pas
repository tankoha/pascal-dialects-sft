unit TokenParser;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Types;

type
  TToken = record
    Text: string;
    IsKeyword: Boolean;
  end;

  TTokenParser = class
  public
    class function ParseTokens(const AText: string; const AKeywords: TStringList): TList<TToken>;
  end;

implementation

{ TTokenParser }

class function TTokenParser.ParseTokens(const AText: string; const AKeywords: TStringList): TList<TToken>;
var
  Tokens: TList<TToken>;
  TokenText: string;
  KeywordSet: TStringList;
  Token: TToken;
begin
  Tokens := TList<TToken>.Create;
  try
    TokenText := AText;
    KeywordSet := TStringList.Create;
    try
      KeywordSet.Assign(AKeywords);
      while TokenText <> '' do
      begin
        TokenText := TrimLeft(TokenText);
        if TokenText = '' then Break;
        var TokenEnd := Pos(' ', TokenText);
        if TokenEnd = 0 then TokenEnd := Length(TokenText) + 1;
        Token.Text := Copy(TokenText, 1, TokenEnd - 1);
        Token.IsKeyword := KeywordSet.IndexOf(Token.Text) >= 0;
        Tokens.Add(Token);
        TokenText := Copy(TokenText, TokenEnd + 1, MaxInt);
      end;
    finally
      KeywordSet.Free;
    end;
  except
    Tokens.Free;
    raise;
  end;
  Result := Tokens;
end;

end.
