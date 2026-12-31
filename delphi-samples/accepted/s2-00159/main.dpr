program TestMathUtils;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, MathUtils;

type
  TSquareOperation = class(TInterfacedObject, IMathOperation)
  public
    function Apply(X: Integer): Integer;
  end;

function TSquareOperation.Apply(X: Integer): Integer;
begin
  Result := X * X;
end;

var
  Op: IMathOperation;
  Sum: Integer;
begin
  Op := TSquareOperation.Create;
  Sum := Calculate(10, Op);
  Writeln('Sum of squares from 1 to 10: ', Sum);
end.
