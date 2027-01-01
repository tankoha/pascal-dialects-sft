unit Geometry;

interface

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

function Distance(P1, P2: TPoint): Double;
function IsRightAngle(A, B, C: TPoint): Boolean;

implementation

function Distance(P1, P2: TPoint): Double;
begin
  Result := Sqrt(Sqr(P2.X - P1.X) + Sqr(P2.Y - P1.Y));
end;

function IsRightAngle(A, B, C: TPoint): Boolean;
begin
  var ABX := B.X - A.X;
  var ABY := B.Y - A.Y;
  var BCX := C.X - B.X;
  var BCY := C.Y - B.Y;
  Result := (ABX * BCX + ABY * BCY) = 0;
end;

end.
