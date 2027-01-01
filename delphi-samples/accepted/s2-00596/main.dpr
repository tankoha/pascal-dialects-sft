program DistanceCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPoint = record
    X, Y: Integer;
  end;

function CalculateDistance(P1, P2: TPoint): Integer;
begin
  Result := (P1.X - P2.X) * (P1.X - P2.X) + (P1.Y - P2.Y) * (P1.Y - P2.Y);
end;

var
  A, B: TPoint;
  Distance: Integer;
begin
  A.X := 1; A.Y := 2;
  B.X := 4; B.Y := 6;
  Distance := CalculateDistance(A, B);
  Writeln('Distance: ', Distance);
end.
