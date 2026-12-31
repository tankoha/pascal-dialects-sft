program SortPointsByDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  Point = class
  private
    FX, FY: Integer;
  public
    constructor Create(X, Y: Integer);
    function Distance: Integer;
  end;

constructor Point.Create(X, Y: Integer);
begin
  FX := X;
  FY := Y;
end;

function Point.Distance: Integer;
begin
  Result := FX * FX + FY * FY;
end;

var
  Points: TList<Point>;
  P: Point;
begin
  Points := TList<Point>.Create;
  try
    Points.Add(Point.Create(1, 2));
    Points.Add(Point.Create(3, 4));
    Points.Add(Point.Create(0, 0));
    Points.Add(Point.Create(-1, -1));

    Points.Sort(TComparer<Point>.Construct(
      function(const A, B: Point): Integer
      begin
        Result := A.Distance - B.Distance;
      end
    ));

    for P in Points do
    begin
      WriteLn('Point(', P.FX, ', ', P.FY, ')');
      P.Free;
    end;
  finally
    Points.Free;
  end;
end.
