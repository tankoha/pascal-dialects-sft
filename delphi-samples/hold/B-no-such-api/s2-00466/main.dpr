program ExpressionParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.StrUtils;

type
  EInvalidExpression = class(Exception);

  IExpressionParser = interface
    function Parse(const Expression: string): Double;
  end;

  TSimpleExpressionParser = class(TInterfacedObject, IExpressionParser)
  public
    function Parse(const Expression: string): Double;
  end;

{ TSimpleExpressionParser }

function TSimpleExpressionParser.Parse(const Expression: string): Double;
var
  Parts: TArray<string>;
  Left, Right: Double;
  Operator: Char;
  I: Integer;
begin
  Parts := Expression.Split([' ']);
  if Length(Parts) <> 3 then
    raise EInvalidExpression.Create('Invalid expression format');

  if not StrToFloat(Parts[0], Left) or not StrToFloat(Parts[2], Right) then
    raise EInvalidExpression.Create('Invalid numbers in expression');

  Operator := Parts[1][1];
  case Operator of
    '+': Result := Left + Right;
    '-': Result := Left - Right;
    else raise EInvalidExpression.Create('Invalid operator');
  end;
end;

var
  Parser: IExpressionParser;
  Expression: string;
begin
  Parser := TSimpleExpressionParser.Create;
  try
    ReadLn(Expression);
    try
      Writeln(Parser.Parse(Expression));
    except
      on E: EInvalidExpression do
        Writeln('Error: ', E.Message);
    end;
  finally
    Parser := nil;
  end;
end.
