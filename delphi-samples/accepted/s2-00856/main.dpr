program TriangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDimensions = record
    A, B, C: Double;
  end;

function CalculateTriangleArea(a, b, c: Double): Double;
var
  s: Double;
begin
  s := (a + b + c) / 2;
  Result := Sqrt(s * (s - a) * (s - b) * (s - c));
end;

var
  Triangle: TDimensions;
begin
  Triangle.A := 3.0;
  Triangle.B := 4.0;
  Triangle.C := 5.0;
  Writeln('Area: ', CalculateTriangleArea(Triangle.A, Triangle.B, Triangle.C):0:2);
end.
