unit TokenizerUnit;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  ITokenizer = interface
    function Tokenize(const Expression: string): TList<string>;
  end;

  MathTokenizer = class(TInterfacedObject, ITokenizer)
  public
    function Tokenize(const Expression: string): TList<string>;
  end;

implementation

function MathTokenizer.Tokenize(const Expression: string): TList<string>;
var
  Tokens: TList<string>;
  i: Integer;
  CurrentToken: string;
  C: Char;
begin
  Tokens := TList<string>.Create;
  try
    i := 0;
    while i < Expression.Length do
    begin
      C := Expression[i];
      if (C = ' ') or (C = '\t') or (C = '\n') or (C = '\r') then
        Inc(i)
      else if (C = '+') or (C = '-') or (C = '*') or (C = '/') or (C = '(') or (C = ')') then
      begin
        Tokens.Add(C);
        Inc(i);
      end
      else if C in ['0'..'9'] then
      begin
        CurrentToken := '';
        while (i < Expression.Length) and (Expression[i] in ['0'..'9']) do
        begin
          CurrentToken := CurrentToken + Expression[i];
          Inc(i);
        end;
        Tokens.Add(CurrentToken);
      end
      else
        Inc(i);
    end;
    Result := Tokens;
  end;
end;

end.
