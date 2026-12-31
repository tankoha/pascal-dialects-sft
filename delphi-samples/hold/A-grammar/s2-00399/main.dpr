program TestTokenizer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TokenizerUnit;

var
  Tokenizer: ITokenizer;
  Tokens: TList<string>;
  i: Integer;
begin
  Tokenizer := MathTokenizer.Create;
  try
    Tokens := Tokenizer.Tokenize('3 + 4 * 2');
    for i := 0 to Tokens.Count - 1 do
      Writeln(Tokens[i]);

    Tokens := Tokenizer.Tokenize('(10 - 5) / 2');
    for i := 0 to Tokens.Count - 1 do
      Writeln(Tokens[i]);

    Tokens := Tokenizer.Tokenize('123 + 45');
    for i := 0 to Tokens.Count - 1 do
      Writeln(Tokens[i]);
  finally
    Tokenizer := nil;
  end;
end.
