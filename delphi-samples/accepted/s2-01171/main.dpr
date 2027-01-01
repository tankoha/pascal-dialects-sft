program CalculateRectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TShapeType = (stRectangle, stCircle);

var
  Shape: TShapeType;
  Area: Integer;
begin
  Shape := stRectangle;
  var Width := 5;
  var Height := 3;
  Area := Width * Height;
  WriteLn('Area of rectangle: ', Area);
end.
