program Points;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

var
  Points: array of TPoint;
  P: TPoint;
  Distance: Double;
begin
  SetLength(Points, 3);
  Points[0].X := 1; Points[0].Y := 2;
  Points[1].X := 3; Points[1].Y := 4;
  Points[2].X := 5; Points[2].Y := 6;

  for P in Points do
  begin
    Distance := Sqrt(P.X * P.X + P.Y * P.Y);
    WriteLn(Format('Point(%d, %d) Distance: %.1f', [P.X, P.Y, Distance]));
  end;
end.
