program DistanceCalculation;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

function Distance(A, B: TPoint): Double;
begin
  Result := Sqrt(Sqr(A.X - B.X) + Sqr(A.Y - B.Y));
end;

var
  Points: TList<TPoint>;
  A, B: TPoint;
begin
  Points := TList<TPoint>.Create;
  try
    A.X := 0; A.Y := 0; Points.Add(A);
    A.X := 3; A.Y := 4; Points.Add(A);
    A.X := 5; A.Y := 12; Points.Add(A);

    for var I := 0 to Points.Count - 1 do
      for var J := I + 1 to Points.Count - 1 do
      begin
        B := Points[I];
        A := Points[J];
        WriteLn('Distance between (', B.X, ', ', B.Y, ') and (', A.X, ', ', A.Y, '): ', Distance(B, A):0:2);
      end;
  finally
    Points.Free;
  end;
end.
