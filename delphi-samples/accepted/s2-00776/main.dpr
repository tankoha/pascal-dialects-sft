program DistanceCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
    function Distance(const Other: TPoint): Double;
  end;

function TPoint.Distance(const Other: TPoint): Double;
begin
  Result := Sqrt(Sqr(X - Other.X) + Sqr(Y - Other.Y));
end;

procedure main;
var
  P1, P2: TPoint;
begin
  P1.X := 0; P1.Y := 0;
  P2.X := 3; P2.Y := 4;
  Writeln(Round(P1.Distance(P2)));
end;

begin
  main;
end.
