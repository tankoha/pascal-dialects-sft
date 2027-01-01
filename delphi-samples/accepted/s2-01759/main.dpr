program TestGeometry;

{$APPTYPE CONSOLE}

uses
  Geometry, System.SysUtils;

var
  A, B, C: TPoint;
begin
  A.X := 0; A.Y := 0;
  B.X := 3; B.Y := 0;
  C.X := 3; C.Y := 4;

  Writeln('Distance between A and B: ', Distance(A, B):0:2);
  Writeln('Points A, B, C form a right angle at B: ', BoolToStr(IsRightAngle(A, B, C), True));
end.
