program PointDistance;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint<T> = record
    X, Y: T;
  end;

  TPointHelper<T> = class
    class function Distance(const P1, P2: TPoint<T>): Double;
  end;

class function TPointHelper<T>.Distance(const P1, P2: TPoint<T>): Double;
begin
  Result := Sqrt(Sqr(P1.X - P2.X) + Sqr(P1.Y - P2.Y));
end;

var
  A, B: TPoint<Double>;
begin
  A.X := 1.0; A.Y := 2.0;
  B.X := 4.0; B.Y := 6.0;
  Writeln(Format('%.2f', [TPointHelper<Double>.Distance(A, B)]));
end.
