program DistanceCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
    function DistanceTo(Other: TPoint): Double;
  end;

function TPoint.DistanceTo(Other: TPoint): Double;
var
  DX, DY: Double;
begin
  DX := X - Other.X;
  DY := Y - Other.Y;
  Result := Sqrt(DX * DX + DY * DY);
end;

var
  A, B: TPoint;
begin
  A.X := 0; A.Y := 0;
  B.X := 3; B.Y := 4;
  Writeln('Distance: ', A.DistanceTo(B):0:2);
end.
