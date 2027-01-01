program SimpleExpressionParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Expression = class
  public
    A, B: Integer;
    function Evaluate: Integer; virtual;
  end;

  Addition = class(Expression)
  public
    function Evaluate: Integer; override;
  end;

  Subtraction = class(Expression)
  public
    function Evaluate: Integer; override;
  end;

  Multiplication = class(Expression)
  public
    function Evaluate: Integer; override;
  end;

  Division = class(Expression)
  public
    function Evaluate: Integer; override;
  end;

{ Expression }

function Expression.Evaluate: Integer;
begin
  Result := 0;
end;

{ Addition }

function Addition.Evaluate: Integer;
begin
  Result := A + B;
end;

{ Subtraction }

function Subtraction.Evaluate: Integer;
begin
  Result := A - B;
end;

{ Multiplication }

function Multiplication.Evaluate: Integer;
begin
  Result := A * B;
end;

{ Division }

function Division.Evaluate: Integer;
begin
  Result := A div B;
end;

var
  Input: string;
  Tokens: TArray<string>;
  A, B: Integer;
  Op: Char;
  Expr: Expression;
begin
  Input := '10 + 11';
  Tokens := Input.Split([' ']);
  A := StrToInt(Tokens[0]);
  Op := Tokens[1][1];
  B := StrToInt(Tokens[2]);

  case Op of
    '+': Expr := Addition.Create;
    '-': Expr := Subtraction.Create;
    '*': Expr := Multiplication.Create;
    '/': Expr := Division.Create;
  end;

  Expr.A := A;
  Expr.B := B;
  try
    Writeln(Expr.Evaluate);
  finally
    Expr.Free;
  end;
end.
