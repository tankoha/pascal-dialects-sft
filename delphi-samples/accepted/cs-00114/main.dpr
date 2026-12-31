program Points;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

function Distance(P1, P2: TPoint): Double;
begin
  Result := Sqrt(Sqr(P2.X - P1.X) + Sqr(P2.Y - P1.Y));
end;

var
  P1, P2: TPoint;
begin
  P1.X := 3; P1.Y := 4;
  P2.X := 6; P2.Y := 8;
  Writeln('Point 1: (', P1.X, ', ', P1.Y, ')');
  Writeln('Point 2: (', P2.X, ', ', P2.Y, ')');
  Writeln('Distance: ', Distance(P1, P2):0:2);
end.
