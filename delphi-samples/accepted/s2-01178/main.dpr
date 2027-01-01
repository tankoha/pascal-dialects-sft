program ExpressionParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TExpression = class
  public
    function Evaluate: Double; virtual; abstract;
  end;

  TNumber = class(TExpression)
  private
    FValue: Double;
  public
    constructor Create(Value: Double);
    function Evaluate: Double; override;
  end;

  TAdd = class(TExpression)
  private
    FLeft, FRight: TExpression;
  public
    constructor Create(Left, Right: TExpression);
    function Evaluate: Double; override;
  end;

constructor TNumber.Create(Value: Double);
begin
  FValue := Value;
end;

function TNumber.Evaluate: Double;
begin
  Result := FValue;
end;

constructor TAdd.Create(Left, Right: TExpression);
begin
  FLeft := Left;
  FRight := Right;
end;

function TAdd.Evaluate: Double;
begin
  Result := FLeft.Evaluate + FRight.Evaluate;
end;

var
  Root: TExpression;
  Left: TExpression;
  Right: TExpression;
begin
  Left := TNumber.Create(3.5);
  try
    Right := TNumber.Create(2.1);
    try
      Root := TAdd.Create(Left, Right);
      try
        Writeln(FormatFloat('0.0', Root.Evaluate));
      finally
        Root.Free;
      end;
    finally
      Right.Free;
    end;
  finally
    Left.Free;
  end;
end.
