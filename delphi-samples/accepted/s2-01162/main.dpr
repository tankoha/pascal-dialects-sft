program ArithmeticParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IParser = interface
    function Parse(const Expression: string): Integer;
  end;

  TArithmeticParser = class(TInterfacedObject, IParser)
  public
    function Parse(const Expression: string): Integer;
  end;

{ TArithmeticParser }

function TArithmeticParser.Parse(const Expression: string): Integer;
var
  OperatorPos: Integer;
  Left, Right: Integer;
  Operator: Char;
begin
  if Length(Expression) < 3 then
    raise Exception.Create('Invalid expression format');

  OperatorPos := Pos('+', Expression);
  if OperatorPos = 0 then
  begin
    OperatorPos := Pos('-', Expression);
    if OperatorPos = 0 then
    begin
      OperatorPos := Pos('*', Expression);
      if OperatorPos = 0 then
      begin
        OperatorPos := Pos('/', Expression);
        if OperatorPos = 0 then
          raise Exception.Create('Invalid operator');
      end;
    end;
  end;

  Operator := Expression[OperatorPos];
  Left := StrToInt(Copy(Expression, 1, OperatorPos - 1));
  Right := StrToInt(Copy(Expression, OperatorPos + 1, Length(Expression)));

  case Operator of
    '+': Result := Left + Right;
    '-': Result := Left - Right;
    '*': Result := Left * Right;
    '/': Result := Left div Right;
  else
    raise Exception.Create('Invalid operator');
  end;
end;

var
  Parser: IParser;
  Expression: string;
begin
  Expression := '3+5';
  try
    Parser := TArithmeticParser.Create;
    try
      Writeln(Parser.Parse(Expression));
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Parser := nil;
  end;
end.
