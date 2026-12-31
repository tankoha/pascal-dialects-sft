program Tokenizer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TTokenKind = (tkNumber, tkName, tkSymbol);
  TToken = record
    Kind: TTokenKind;
    Text: string;
  end;

function Tokenize(const Expr: string): TList<TToken>;
var
  Tokens: TList<TToken>;
  i: Integer;
  Start: Integer;
  Kind: TTokenKind;
  Token: TToken;
begin
  Tokens := TList<TToken>.Create;
  try
    i := 1;
    while i <= Length(Expr) do
    begin
      Start := i;
      if (Expr[i] in ['0'..'9']) then
      begin
        while (i <= Length(Expr)) and (Expr[i] in ['0'..'9']) do
          Inc(i);
        Kind := tkNumber;
      end
      else if (Expr[i] in ['a'..'z', 'A'..'Z']) then
      begin
        Inc(i);
        while (i <= Length(Expr)) and (Expr[i] in ['a'..'z', 'A'..'Z', '0'..'9']) do
          Inc(i);
        Kind := tkName;
      end
      else
      begin
        Inc(i);
        Kind := tkSymbol;
      end;
      Token.Kind := Kind;
      Token.Text := Copy(Expr, Start, i - Start);
      Tokens.Add(Token);
    end;
    Result := Tokens;
  except
    Tokens.Free;
    raise;
  end;
end;

var
  Tokens: TList<TToken>;
  Token: TToken;
begin
  Tokens := Tokenize('12+(x1*3)-45');
  try
    for Token in Tokens do
    begin
      case Token.Kind of
        tkNumber: WriteLn('number ', Token.Text);
        tkName: WriteLn('name ', Token.Text);
        tkSymbol: WriteLn('symbol ', Token.Text);
      end;
    end;
    WriteLn('Tokens: ', Tokens.Count);
  finally
    Tokens.Free;
  end;
end.
