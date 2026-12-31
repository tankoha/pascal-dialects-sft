program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IShape = interface
    ['{12345678-1234-1234-1234-123456789ABC}']
    function Area: Double;
  end;

  TCircleArea = reference to function(const R: Double): Double;
  TRectangleArea = reference to function(const W, H: Double): Double;

  Circle = record
    Radius: Double;
    FArea: TCircleArea;
    function GetArea: Double;
  end;

  Rectangle = record
    Width, Height: Double;
    FArea: TRectangleArea;
    function GetArea: Double;
  end;

{ Circle }

function Circle.GetArea: Double;
begin
  Result := FArea(Radius);
end;

{ Rectangle }

function Rectangle.GetArea: Double;
begin
  Result := FArea(Width, Height);
end;

begin
  var CircleArea: TCircleArea;
  CircleArea := function(const R: Double): Double
  begin
    Result := 3.141592653589793 * R * R;
  end;

  var RectangleArea: TRectangleArea;
  RectangleArea := function(const W, H: Double): Double
  begin
    Result := W * H;
  end;

  var C: Circle;
  C.Radius := 5.0;
  C.FArea := CircleArea;
  Writeln('Circle area: ', C.GetArea:0:2);

  var R: Rectangle;
  R.Width := 4.0;
  R.Height := 6.0;
  R.FArea := RectangleArea;
  Writeln('Rectangle area: ', R.GetArea:0:2);
end.
