program TestShapes;

{$APPTYPE CONSOLE}

uses
  Shapes, System.SysUtils;

var
  Shapes: array of IShape;
  Total: Double;
begin
  SetLength(Shapes, 2);
  Shapes[0] := TCircle.Create(5);
  Shapes[1] := TRectangle.Create(4, 6);

  Total := TotalArea(Shapes);
  Writeln('Total area: ', Total:0:2);
end.
