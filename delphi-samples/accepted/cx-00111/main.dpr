program TrapezoidalIntegration;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TRealFunc = reference to function(X: Double): Double;
  IIntegrator = interface
    ['{B8A3F8E0-1D4A-4E2B-A7C5-1F2B3D8C9D1E}']
    function Integrate(const F: TRealFunc; A, B: Double; Steps: Integer): Double;
  end;

  TTrapezoid = class(TInterfacedObject, IIntegrator)
  public
    function Integrate(const F: TRealFunc; A, B: Double; Steps: Integer): Double;
  end;

function TTrapezoid.Integrate(const F: TRealFunc; A, B: Double; Steps: Integer): Double;
var
  i: Integer;
  X, StepSize: Double;
  Sum: Double;
begin
  StepSize := (B - A) / Steps;
  Sum := 0.5 * (F(A) + F(B));
  for i := 1 to Steps - 1 do
  begin
    X := A + i * StepSize;
    Sum := Sum + F(X);
  end;
  Result := Sum * StepSize;
end;

var
  Integrator: IIntegrator;
begin
  Integrator := TTrapezoid.Create;
  try
    Writeln(Format('x*x: %.3f', [Integrator.Integrate(function(X: Double): Double
    begin Result := X * X; end, 0, 3, 3)]));
    Writeln(Format('2*x+1: %.3f', [Integrator.Integrate(function(X: Double): Double
    begin Result := 2 * X + 1; end, 0, 4, 4)]));
  finally
    Integrator := nil;
  end;
end.
