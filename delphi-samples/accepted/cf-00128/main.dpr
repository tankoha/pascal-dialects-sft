program PolygonArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
  end;

  TEdgeProc = reference to procedure(A, B: TPoint);

  TPolygon = class
  private
    FPoints: TList<TPoint>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddCorner(X, Y: Integer);
    procedure ForEachEdge(Proc: TEdgeProc);
  end;

{ TPolygon }

constructor TPolygon.Create;
begin
  FPoints := TList<TPoint>.Create;
end;

destructor TPolygon.Destroy;
begin
  FPoints.Free;
  inherited;
end;

procedure TPolygon.AddCorner(X, Y: Integer);
var
  P: TPoint;
begin
  P.X := X;
  P.Y := Y;
  FPoints.Add(P);
end;

procedure TPolygon.ForEachEdge(Proc: TEdgeProc);
var
  i: Integer;
  A, B: TPoint;
begin
  for i := 0 to FPoints.Count - 1 do
  begin
    A := FPoints[i];
    B := FPoints[(i + 1) mod FPoints.Count];
    Proc(A, B);
  end;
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
      procedure(A, B: TPoint)
      begin
        WriteLn('(', A.X, ',', A.Y, ')-(', B.X, ',', B.Y, ')');
      end);

    Area := 0;
    Poly.ForEachEdge(
      procedure(A, B: TPoint)
      begin
        Area := Area + (A.X * B.Y - A.Y * B.X);
      end);
    Area := Abs(Area) / 2;
    WriteLn('Area: ', Area:0:1);
  finally
    Poly.Free;
  end;
end.
