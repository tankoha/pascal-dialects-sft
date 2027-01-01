program ExpressionParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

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

var
  Expr: Expression;
begin
  Expr := Addition.Create;
  try
    Expr.A := 5;
    Expr.B := 3;
    Writeln(Expr.Evaluate);
  finally
    Expr.Free;
  end;
end.
