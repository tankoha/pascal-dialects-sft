program PointDistances;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
    function Distance: Double;
  end;

function TPoint.Distance: Double;
begin
  Result := Sqrt(X * X + Y * Y);
end;

var
  Points: TList<TPoint>;
  P: TPoint;
begin
  Points := TList<TPoint>.Create;
  try
    P.X := 1; P.Y := 1; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 5; P.Y := 12; Points.Add(P);

    for var i := 0 to Points.Count - 1 do
    begin
      P := Points[i];
      WriteLn('Point(', P.X, ', ', P.Y, ') has distance ', P.Distance:0:2);
    end;
  finally
    Points.Free;
  end;
end.
