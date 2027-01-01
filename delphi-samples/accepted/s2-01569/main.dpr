program GeometryDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Point = class
  public
    X, Y: Integer;
    constructor Create(X, Y: Integer);
    function DistanceTo(const Other: Point): Double;
  end;

  Line = class(Point)
  public
    function Slope: Double;
  end;

{ Point }

constructor Point.Create(X, Y: Integer);
begin
  Self.X := X;
  Self.Y := Y;
end;

function Point.DistanceTo(const Other: Point): Double;
begin
  Result := Sqrt(Sqr(X - Other.X) + Sqr(Y - Other.Y));
end;

{ Line }

function Line.Slope: Double;
begin
  if X = 0 then
    Result := 0
  else
    Result := Y / X;
end;

var
  P1, P2: Line;
begin
  P1 := Line.Create(3, 4);
  P2 := Line.Create(6, 8);

  Writeln('Point 1: ', P1.X, ', ', P1.Y);
  Writeln('Slope of Point 1: ', Format('%0.3f', [P1.Slope]));
  Writeln('Point 2: ', P2.X, ', ', P2.Y);
  Writeln('Slope of Point 2: ', Format('%0.3f', [P2.Slope]));
  Writeln('Distance between Point 1 and Point 2: ', Format('%0.3f', [P1.DistanceTo(P2)]));

  P1.Free;
  P2.Free;
end.
