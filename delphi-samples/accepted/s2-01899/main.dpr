program TestShapes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, Shapes;

var
  shapes: TList<IShape>;
  totalArea: Double;
begin
  shapes := TList<IShape>.Create;
  try
    shapes.Add(Circle.Create(5));
    shapes.Add(Rectangle.Create(4, 6));

    totalArea := 0;
    for var shape in shapes do
      totalArea := totalArea + shape.GetArea;

    WriteLn('Total area: ', totalArea:0:2);
  finally
    shapes.Free;
  end;
end.
