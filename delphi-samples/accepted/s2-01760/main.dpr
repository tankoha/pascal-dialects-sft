program TestPointDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, PointUtils;

var
  P1, P2, P3: Point;
  Dist: Double;
begin
  P1 := Point.Create(0, 0);
  P2 := Point.Create(3, 4);
  P3 := Point.Create(6, 8);
  try
    Dist := P1.DistanceTo(P2);
    WriteLn(Format('Distance between Point1 and Point2: %.2f', [Dist]));

    Dist := P1.DistanceTo(P3);
    WriteLn(Format('Distance between Point1 and Point3: %.2f', [Dist]));

    Dist := P2.DistanceTo(P3);
    WriteLn(Format('Distance between Point2 and Point3: %.2f', [Dist]));
  finally
    P3.Free;
    P2.Free;
    P1.Free;
  end;
end.
