program PointDistance;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPoint = class
  private
    FX: Single;
    FY: Single;
  public
    property X: Single read FX write FX;
    property Y: Single read FY write FY;
  end;

  TDistanceCalculator = class
  public
    class function CalculateDistance(const P1, P2: TPoint): Single;
  end;

{ TDistanceCalculator }

class function TDistanceCalculator.CalculateDistance(const P1, P2: TPoint): Single;
var
  dx, dy: Single;
begin
  dx := P1.X - P2.X;
  dy := P1.Y - P2.Y;
  Result := Sqrt(dx * dx + dy * dy);
end;

var
  P1, P2: TPoint;
  distance: Single;
begin
  P1 := TPoint.Create;
  P2 := TPoint.Create;
  try
    P1.X := 1.0;
    P1.Y := 2.0;
    P2.X := 4.0;
    P2.Y := 6.0;

    distance := TDistanceCalculator.CalculateDistance(P1, P2);
    WriteLn('Distance: ', Format('%.2f', [distance]));
  finally
    P1.Free;
    P2.Free;
  end;
end.
