program LineSegmentIntersection;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Point = class
  public
    X, Y: Integer;
    constructor Create(AX, AY: Integer);
  end;

  LineSegment = class
  public
    Start, EndPoint: Point;
    constructor Create(AStart, AEnd: Point);
    function Intersects(Other: LineSegment): Boolean;
  end;

{ Point }

constructor Point.Create(AX, AY: Integer);
begin
  X := AX;
  Y := AY;
end;

{ LineSegment }

constructor LineSegment.Create(AStart, AEnd: Point);
begin
  Start := AStart;
  EndPoint := AEnd;
end;

function LineSegment.Intersects(Other: LineSegment): Boolean;
var
  A, B, C, D: Point;
  ComparePoints: function(P1, P2: Point): Boolean;
  Orientation: function(P, Q, R: Point): Integer;
begin
  A := Start;
  B := EndPoint;
  C := Other.Start;
  D := Other.EndPoint;

  ComparePoints := function(P1, P2: Point): Boolean
  begin
    Result := (P1.X = P2.X) and (P1.Y = P2.Y);
  end;

  Orientation := function(P, Q, R: Point): Integer
  begin
    Result := (Q.Y - P.Y) * (R.X - Q.X) - (Q.X - P.X) * (R.Y - Q.Y);
  end;

  if ComparePoints(A, C) or ComparePoints(A, D) or
     ComparePoints(B, C) or ComparePoints(B, D) then
  begin
    Result := True;
    Exit;
  end;

  Result := (Orientation(A, B, C) * Orientation(A, B, D) < 0) and
            (Orientation(C, D, A) * Orientation(C, D, B) < 0);
end;

var
  A, B, C, D: Point;
  Segment1, Segment2: LineSegment;
begin
  A := Point.Create(0, 0);
  B := Point.Create(2, 2);
  C := Point.Create(1, 1);
  D := Point.Create(3, 3);
  try
    Segment1 := LineSegment.Create(A, B);
    Segment2 := LineSegment.Create(C, D);
    try
      if Segment1.Intersects(Segment2) then
        Writeln('Intersect')
      else
        Writeln('No intersect');
    finally
      Segment2.Free;
      Segment1.Free;
    end;
  finally
    D.Free;
    C.Free;
    B.Free;
    A.Free;
  end;
end.
