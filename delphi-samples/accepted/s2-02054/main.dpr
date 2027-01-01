program ExpressionParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Parser = class
  public
    function Parse(const Expression: string): string; virtual;
  end;

  ArithmeticParser = class(Parser)
  public
    function Parse(const Expression: string): string; override;
  end;

{ Parser }

function Parser.Parse(const Expression: string): string;
begin
  Result := 'Base parser: ' + Expression;
end;

{ ArithmeticParser }

function ArithmeticParser.Parse(const Expression: string): string;
var
  Tokens: array of string;
  A, B: Integer;
  Op: Char;
  I: Integer;
begin
  Tokens := Expression.Split([' '], TStringSplitOptions.excludeEmpty);
  if Length(Tokens) <> 3 then
    Result := 'Invalid expression'
  else
  begin
    A := StrToInt(Tokens[0]);
    Op := Tokens[1][1];
    B := StrToInt(Tokens[2]);
    case Op of
      '+': Result := IntToStr(A + B);
      '-': Result := IntToStr(A - B);
      '*': Result := IntToStr(A * B);
      '/': Result := IntToStr(A div B);
    else
      Result := 'Unknown operator';
    end;
  end;
end;

var
  ArithParser: ArithmeticParser;
begin
  ArithParser := ArithmeticParser.Create;
  try
    Writeln(ArithParser.Parse('5 + 3'));
  finally
    ArithParser.Free;
  end;
end.
