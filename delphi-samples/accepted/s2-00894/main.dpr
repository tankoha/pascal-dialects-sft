program PointDistances;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
    function ToString: string;
    function DistanceTo(const Other: TPoint): Double;
  end;

function TPoint.ToString: string;
begin
  Result := '(' + X.ToString + ', ' + Y.ToString + ')';
end;

function TPoint.DistanceTo(const Other: TPoint): Double;
begin
  Result := Sqrt(Sqr(X - Other.X) + Sqr(Y - Other.Y));
end;

var
  Points: TList<TPoint>;
  P, Q: TPoint;
begin
  Points := TList<TPoint>.Create;
  try
    P.X := 0; P.Y := 0; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 6; P.Y := 8; Points.Add(P);

    for var i := 1 to Points.Count - 1 do
    begin
      Q := Points[0];
      Writeln('Distance from ', Points[0].ToString, ' to ', Points[i].ToString, ': ', Q.DistanceTo(Points[i]):0:2);
    end;
  finally
    Points.Free;
  end;
end.
