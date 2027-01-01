program TestShapes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Shapes, System.Generics.Collections;

type
  TCompareShapes = reference to procedure(const A, B: IShape);

var
  Shapes: TList<IShape>;
  CompareAreas: TCompareShapes;
begin
  Shapes := TList<IShape>.Create;
  try
    Shapes.Add(TCircle.Create(5));
    Shapes.Add(TRectangle.Create(3, 4));

    for var Shape in Shapes do
      Writeln('Area: ', Shape.Area:0:2);

    CompareAreas := procedure(const A, B: IShape)
      begin
        if A.Area > B.Area then
          Writeln('Larger area: ', A.Area:0:2)
        else
          Writeln('Larger area: ', B.Area:0:2);
      end;
    CompareAreas(Shapes[0], Shapes[1]);
  finally
    Shapes.Free;
  end;
end.
