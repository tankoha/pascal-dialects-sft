program ShapeAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  IShape = interface
    ['{12345678-1234-1234-1234-123456789ABC}']
    function Area: Double;
  end;

  Circle = record
    Radius: Double;
    FArea: TProc<Double>;
    function GetArea: Double;
  end;

  Rectangle = record
    Width, Height: Double;
    FArea: TProc<Double>;
    function GetArea: Double;
  end;

var
  CircleArea: TProc<Double>;
  RectangleArea: TProc<Double>;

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
  CircleArea := function(const R: Double): Double
  begin
    Result := 3.141592653589793 * R * R;
  end;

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
