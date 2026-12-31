program PointDistance;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

var
  Points: array of TPoint;
  i, j: Integer;
begin
  SetLength(Points, 2);
  Points[0].X := 1; Points[0].Y := 2;
  Points[1].X := 4; Points[1].Y := 6;

  for i := 0 to High(Points) do
    for j := i + 1 to High(Points) do
      Writeln('Distance between (', Points[i].X, ', ', Points[i].Y, ') and (',
              Points[j].X, ', ', Points[j].Y, '): ', Format('%2.2f', [Sqrt(Sqr(Points[i].X - Points[j].X) + Sqr(Points[i].Y - Points[j].Y))]));
end.
