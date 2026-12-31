program PolygonArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

  TPolygon = class
  private
    FPoints: array of TPoint;
    FCount: Integer;
  public
    procedure AddCorner(X, Y: Integer);
    procedure ForEachEdge(const Proc: TProcEdge);
  end;

  TProcEdge = reference to procedure(const P1, P2: TPoint);

procedure TPolygon.AddCorner(X, Y: Integer);
begin
  if FCount = 0 then
    SetLength(FPoints, 1, 1)
  else
    SetLength(FPoints, FCount + 1);
  FPoints[FCount].X := X;
  FPoints[FCount].Y := Y;
  Inc(FCount);
end;

procedure TPolygon.ForEachEdge(const Proc: TProcEdge);
var
  i: Integer;
begin
  for i := 0 to FCount - 1 do
    Proc(FPoints[i], FPoints[(i + 1) mod FCount]);
end;

var
  Poly: TPolygon;
  Area: Double;
begin
  Poly := TPolygon.Create;
  try
    Poly.AddCorner(0, 0);
    Poly.AddCorner(4, 0);
    Poly.AddCorner(4, 3);
    Poly.AddCorner(0, 3);

    Poly.ForEachEdge(
      procedure(const P1, P2: TPoint)
      begin
        WriteLn('(', P1.X, ',', P1.Y, ')-(', P2.X, ',', P2.Y, ')');
      end
    );

    Area := 0.0;
    Poly.ForEachEdge(
      procedure(const P1, P2: TPoint)
      begin
        Area := Area + (P1.X * P2.Y - P2.X * P1.Y);
      end
    );
    Area := Abs(Area) / 2;

    WriteLn('Area: ', Format('%.1f', [Area]));
  finally
    Poly.Free;
  end;
end.
