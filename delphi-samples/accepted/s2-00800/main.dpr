program TestPoint;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, PointUnit;

var
  P1, P2: Point;
  Dist: Double;
begin
  P1 := Point.Create;
  try
    P1.X := 3;
    P1.Y := 4;
    P2 := Point.Create;
    try
      P2.X := 0;
      P2.Y := 0;
      Dist := Point.DistanceTo(P1, P2);
      WriteLn('Distance: ', Dist:0:2);
    finally
      P2.Free;
    end;
  finally
    P1.Free;
  end;
end.
