program PolygonArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Defaults;

type
  TShapeType = (stTriangle, stRectangle);

  TPolygon<T> = class
  public
    class function CalculateArea(A: T): Double; static;
  end;

{ TPolygon<T> }

class function TPolygon<T>.CalculateArea(A: T): Double;
begin
  if TComparer<TShapeType>.Default.Compare(A, stTriangle) = 0 then
    Result := 0.5 * 3 * 4 // Assuming base 3, height 4
  else if TComparer<TShapeType>.Default.Compare(A, stRectangle) = 0 then
    Result := 5 * 6 // Assuming length 5, width 6
  else
    Result := 0;
end;

var
  ShapeType: TShapeType;
begin
  ShapeType := stTriangle; // Example: calculate area of a triangle
  Writeln('Area: ', Format('%6.1f', [TPolygon<TShapeType>.CalculateArea(ShapeType)]));
end.
