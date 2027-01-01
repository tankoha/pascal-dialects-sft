program PolygonArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Integer;
  end;

  TFillRule = (frEvenOdd, frNonZero);

var
  Vertices: array of TPoint;
  Area: Double;
  P: TPoint;
begin
  SetLength(Vertices, 4);
  P.X := 0; P.Y := 0; Vertices[0] := P;
  P.X := 4; P.Y := 0; Vertices[1] := P;
  P.X := 4; P.Y := 3; Vertices[2] := P;
  P.X := 0; P.Y := 3; Vertices[3] := P;

  Area := 0.0;
  for var i := 0 to High(Vertices) do
  begin
    var j := (i + 1) mod Length(Vertices);
    Area := Area + (Vertices[i].X * Vertices[j].Y) - (Vertices[j].X * Vertices[i].Y);
  end;
  Area := Abs(Area) / 2.0;

  Writeln(Format('Area: %.2f', [Area]));
end.
