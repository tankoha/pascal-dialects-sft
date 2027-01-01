program DistanceCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
    function DistanceTo(const Other: TPoint): Double;
  end;

function TPoint.DistanceTo(const Other: TPoint): Double;
var
  Dx, Dy: Integer;
begin
  Dx := X - Other.X;
  Dy := Y - Other.Y;
  Result := Sqrt(Dx * Dx + Dy * Dy);
end;

var
  Points: TList<TPoint>;
  P1, P2: TPoint;
  D: Double;
begin
  Points := TList<TPoint>.Create;
  try
    P1.X := 0; P1.Y := 0; Points.Add(P1);
    P1.X := 3; P1.Y := 4; Points.Add(P1);
    P1.X := 5; P1.Y := 12; Points.Add(P1);

    for var I := 0 to Points.Count - 1 do
    begin
      P2 := Points[I];
      for var J := I + 1 to Points.Count - 1 do
      begin
        P1 := Points[J];
        D := P2.DistanceTo(P1);
        WriteLn('Distance between ', '(', P2.X, ', ', P2.Y, ') and ', '(', P1.X, ', ', P1.Y, '): ', Format('%.2f', [D]));
      end;
    end;
  finally
    Points.Free;
  end;
end.
