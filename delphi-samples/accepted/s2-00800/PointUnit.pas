unit PointUnit;

interface

type
  Point = class
  private
    FX, FY: Integer;
  public
    property X: Integer read FX write FX;
    property Y: Integer read FY write FY;
    class function DistanceTo(const A, B: Point): Double;
  end;

implementation

class function Point.DistanceTo(const A, B: Point): Double;
var
  Calc: function(X, Y: Integer): Integer;
begin
  Calc := function(X, Y: Integer): Integer
    begin
      Result := (X - Y) * (X - Y);
    end;
  Result := Sqrt(Calc(A.X, B.X) + Calc(A.Y, B.Y));
end;

end.
