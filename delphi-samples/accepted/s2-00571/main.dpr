program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TRect = record
    Left, Top, Right, Bottom: Integer;
    function Area: Integer;
    function IntersectionArea(const Other: TRect): Integer;
  end;

function TRect.Area: Integer;
begin
  Result := Max(0, Right - Left) * Max(0, Bottom - Top);
end;

function TRect.IntersectionArea(const Other: TRect): Integer;
var
  IntersectLeft: Integer;
  IntersectTop: Integer;
  IntersectRight: Integer;
  IntersectBottom: Integer;
begin
  IntersectLeft := Max(Left, Other.Left);
  IntersectTop := Max(Top, Other.Top);
  IntersectRight := Min(Right, Other.Right);
  IntersectBottom := Min(Bottom, Other.Bottom);
  Result := Max(0, IntersectRight - IntersectLeft) * Max(0, IntersectBottom - IntersectTop);
end;

var
  Rect1, Rect2: TRect;
begin
  Rect1.Left := 0; Rect1.Top := 0; Rect1.Right := 4; Rect1.Bottom := 4;
  Rect2.Left := 2; Rect2.Top := 2; Rect2.Right := 6; Rect2.Bottom := 6;

  Writeln('Area of Rect1: ', Rect1.Area);
  Writeln('Area of Rect2: ', Rect2.Area);
  Writeln('Intersection area: ', Rect1.IntersectionArea(Rect2));
end.
