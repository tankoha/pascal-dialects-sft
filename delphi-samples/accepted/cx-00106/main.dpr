program NewtonRootFinder;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ENegativeInput = class(Exception);
  IRootFinder = interface
    ['{B8A3F8E0-1D4A-4E2B-A7C5-1F2B3D8C9D1E}']
    function Compute(X: Double): Double;
  end;

  TNewtonRoot = class(TInterfacedObject, IRootFinder)
  public
    function Compute(X: Double): Double;
  end;

function TNewtonRoot.Compute(X: Double): Double;
const
  Tolerance = 1e-10;
var
  Current, Next: Double;
begin
  if X < 0 then
    raise ENegativeInput.Create('negative input');
  Current := X;
  repeat
    Next := 0.5 * (Current + X / Current);
    Current := Next;
  until Abs(Next - Current) < Tolerance;
  Result := Next;
end;

var
  Finder: IRootFinder;
  X: Double;
  R: Double;
begin
  Finder := TNewtonRoot.Create;
  try
    for X in [2.0, 9.0, -1.0] do
    begin
      try
        R := Finder.Compute(X);
        WriteLn(Format('%1.1f -> %1.4f', [X, R]));
      except
        on E: ENegativeInput do
          WriteLn(Format('%1.1f -> %s', [X, E.Message]));
      end;
    end;
  finally
    Finder := nil;
  end;
end.
