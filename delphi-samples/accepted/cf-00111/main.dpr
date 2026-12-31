program TrapezoidalIntegration;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TRealFunc = reference to function(X: Double): Double;
  IIntegrator = interface
    function Integrate(A, B: Double; Steps: Integer; const F: TRealFunc): Double;
  end;

  TTrapezoid = class(TInterfacedObject, IIntegrator)
  public
    function Integrate(A, B: Double; Steps: Integer; const F: TRealFunc): Double;
  end;

{ TTrapezoid }

function TTrapezoid.Integrate(A, B: Double; Steps: Integer; const F: TRealFunc): Double;
var
  h, Sum: Double;
  i: Integer;
  x: Double;
begin
  h := (B - A) / Steps;
  Sum := 0;
  for i := 0 to Steps do
  begin
    x := A + i * h;
    if (i = 0) or (i = Steps) then
      Sum := Sum + F(x) / 2
    else
      Sum := Sum + F(x);
  end;
  Result := Sum * h;
end;

var
  Integrator: IIntegrator;
  Result1, Result2: Double;
begin
  Integrator := TTrapezoid.Create;
  try
    Result1 := Integrator.Integrate(0, 3, 3, function(x: Double): Double
      begin
        Result := x * x;
      end);
    Result2 := Integrator.Integrate(0, 4, 4, function(x: Double): Double
      begin
        Result := 2 * x + 1;
      end);

    WriteLn('x*x: ', Format('%.3f', [Result1]));
    WriteLn('2*x+1: ', Format('%.3f', [Result2]));
  finally
    Integrator := nil;
  end;
end.
