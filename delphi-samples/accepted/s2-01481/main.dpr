program Geometry;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  EInvalidPoints = class(Exception);
  EZeroArea = class(Exception);

  Point<T> = record
  public
    X, Y: T;
    class function Distance(P1, P2: Point<T>): Double; static;
    class function Area(P1, P2, P3: Point<T>): Double; static;
  end;

{ Point<T> }

class function Point<T>.Distance(P1, P2: Point<T>): Double; static;
begin
  Result := Sqrt((P2.X - P1.X) * (P2.X - P1.X) + (P2.Y - P1.Y) * (P2.Y - P1.Y));
end;

class function Point<T>.Area(P1, P2, P3: Point<T>): Double; static;
begin
  Result := Abs((P2.X - P1.X) * (P3.Y - P1.Y) - (P3.X - P1.X) * (P2.Y - P1.Y)) / 2;
end;

var
  P1, P2, P3: Point<Double>;
  DistanceValue, AreaValue: Double;
begin
  P1.X := 0; P1.Y := 0;
  P2.X := 3; P2.Y := 4;
  P3.X := 0; P3.Y := 0;

  try
    DistanceValue := Point<Double>.Distance(P1, P2);
    Writeln('Distance: ', DistanceValue:0:2);

    AreaValue := Point<Double>.Area(P1, P2, P3);
    if AreaValue = 0 then
      raise EZeroArea.Create('Points are colinear');
    Writeln('Area: ', AreaValue:0:2);
  except
    on E: EInvalidPoints do
      Writeln('Error: ', E.Message);
    on E: EZeroArea do
      Writeln('Error: ', E.Message);
  end;
end.
