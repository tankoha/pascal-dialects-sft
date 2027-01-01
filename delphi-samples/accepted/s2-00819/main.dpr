program GeometryTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, GeometryUnit;

var
  P1, P2: IPoint;
  Dist: Double;
begin
  P1 := Point.Create(1, 2);
  P2 := Point.Create(4, 6);
  Dist := P1.Distance(P2);
  WriteLn('Distance: ', Dist:0:2);
end.
