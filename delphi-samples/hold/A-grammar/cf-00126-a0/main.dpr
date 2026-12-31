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

function Tokenize(const S: string): TList<TToken>;
var
  Tokens: TList<TToken>;
  I: Integer;
  C: Char;
  Start: Integer;
  Kind: TTokenKind;
begin
  Tokens := TList<TToken>.Create;
  I := 1;
  while I <= Length(S) do
  begin
    C := S[I];
    if C in ['0'..'9'] then
    begin
      Start := I;
      while I <= Length(S) and S[I] in ['0'..'9'] do
        Inc(I);
      Kind := tkNumber;
      Tokens.Add(TToken.Create(Kind, Copy(S, Start, I - Start)));
    end
    else if C in ['A'..'Z', 'a'..'z'] then
    begin
      Start := I;
      Inc(I);
      while I <= Length(S) and (S[I] in ['A'..'Z', 'a'..'z', '0'..'9']) do
        Inc(I);
      Kind := tkName;
      Tokens.Add(TToken.Create(Kind, Copy(S, Start, I - Start)));
    end
    else
    begin
      Kind := tkSymbol;
      Tokens.Add(TToken.Create(Kind, C));
      Inc(I);
    end;
  end;
  Result := Tokens;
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
