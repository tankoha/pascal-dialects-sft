program PointDistance;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  TPoint = record
    X, Y: Double;
  end;

  TPointList = class
  private
    FPoints: TList<TPoint>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddPoint(const Point: TPoint);
    function DistanceBetweenFirstAndLast: Double;
  end;

{ TPointList }

constructor TPointList.Create;
begin
  FPoints := TList<TPoint>.Create;
end;

destructor TPointList.Destroy;
begin
  FPoints.Free;
  inherited;
end;

procedure TPointList.AddPoint(const Point: TPoint);
begin
  FPoints.Add(Point);
end;

function TPointList.DistanceBetweenFirstAndLast: Double;
var
  First, Last: TPoint;
begin
  if FPoints.Count < 2 then
    Result := 0
  else
  begin
    First := FPoints[0];
    Last := FPoints[FPoints.Count - 1];
    Result := Sqrt(Sqr(Last.X - First.X) + Sqr(Last.Y - First.Y));
  end;
end;

var
  Points: TPointList;
  P: TPoint;
begin
  Points := TPointList.Create;
  try
    P.X := 0; P.Y := 0; Points.AddPoint(P);
    P.X := 3; P.Y := 4; Points.AddPoint(P);

    WriteLn(Format('%1.1f', [Points.DistanceBetweenFirstAndLast]));
  finally
    Points.Free;
  end;
end.
