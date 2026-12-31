program NewtonRoot;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  IRootFinder = interface
    function Compute(X: Double): Double;
  end;

  ENegativeInput = class(Exception)
  end;

  TNewtonRoot = class(TInterfacedObject, IRootFinder)
  public
    function Compute(X: Double): Double;
  end;

{ TNewtonRoot }

function TNewtonRoot.Compute(X: Double): Double;
var
  Guess: Double;
begin
  if X < 0 then
    raise ENegativeInput.Create('negative input');
  Guess := X;
  while Abs(Guess * Guess - X) > 1e-10 do
    Guess := (Guess + X / Guess) / 2;
  Result := Guess;
end;

var
  Finder: IRootFinder;
  Values: array[0..2] of Double = (2.0, 9.0, -1.0);
  V: Double;
begin
  Finder := TNewtonRoot.Create;
  for V in Values do
  begin
    try
      Writeln(Format('%.1f -> %.4f', [V, Finder.Compute(V)]));
    except
      on E: ENegativeInput do
        Writeln(Format('%.1f -> negative input', [V]));
    end;
  end;
end.
