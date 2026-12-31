program DistanceBetweenPoints;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint<T> = record
    X, Y: T;
  end;

  TUtils = class
  public
    class function Distance<T>(A, B: TPoint<T>): Double;
  end;

class function TUtils.Distance<T>(A, B: TPoint<T>): Double;
begin
  Result := Sqrt(Sqr(A.X - B.X) + Sqr(A.Y - B.Y));
end;

var
  P1, P2: TPoint<Integer>;
begin
  P1.X := 1; P1.Y := 1;
  P2.X := 6; P2.Y := 1;

  Writeln(Format('Distance: %.2f', [TUtils.Distance<Integer>(P1, P2)]));
end.
