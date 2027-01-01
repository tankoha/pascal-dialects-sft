program EuclideanDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Point = record
    X, Y: Integer;
  end;

  TUtils = class
  public
    class function Distance<T>(A, B: Point): Double;
  end;

class function TUtils.Distance<T>(A, B: Point): Double;
begin
  Result := Sqrt(Sqr(A.X - B.X) + Sqr(A.Y - B.Y));
end;

var
  P1, P2: Point;
begin
  P1.X := 1;
  P1.Y := 2;
  P2.X := 4;
  P2.Y := 6;
  Writeln(Format('%.2f', [TUtils.Distance<Integer>(P1, P2)]));
end.
