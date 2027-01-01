unit PointUtils;

interface

type
  Point = class
  private
    FX, FY: Double;
  public
    constructor Create(X, Y: Double);
    function DistanceTo(const Other: Point): Double;
    property X: Double read FX;
    property Y: Double read FY;
  end;

implementation

constructor Point.Create(X, Y: Double);
begin
  FX := X;
  FY := Y;
end;

function Point.DistanceTo(const Other: Point): Double;
begin
  Result := Sqrt(Sqr(FX - Other.X) + Sqr(FY - Other.Y));
end;

end.
