program PointDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Point = class
    X, Y: Double;
  end;

  PointHelper<T> = class
  public
    class function Distance(const A, B: Point): Double;
  end;

{ PointHelper<T> }

class function PointHelper<T>.Distance(const A, B: Point): Double;
begin
  Result := Math.Sqrt(Sqr(A.X - B.X) + Sqr(A.Y - B.Y));
end;

var
  P1, P2: Point;
begin
  P1.X := 1.0; P1.Y := 2.0;
  P2.X := 4.0; P2.Y := 6.0;
  Writeln(Format('%.2f', [PointHelper<Point>.Distance(P1, P2)]));
end.
