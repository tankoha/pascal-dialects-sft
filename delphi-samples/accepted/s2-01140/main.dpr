program RectangleIntersectionTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, RectangleIntersection;

var
  Rect1, Rect2: TRectangle;
begin
  Rect1.Top := 10; Rect1.Left := 10; Rect1.Right := 20; Rect1.Bottom := 20;
  Rect2.Top := 15; Rect2.Left := 15; Rect2.Right := 25; Rect2.Bottom := 25;
  if TRectangleUtils.Intersects(Rect1, Rect2) then
    Writeln('Rectangles intersect')
  else
    Writeln('Rectangles do not intersect');
end.
