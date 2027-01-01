program TriangleArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ETriangleError = class(Exception)
  end;

function CalculateTriangleArea(a, b, c: Double): Double;
var
  s: Double;
begin
  if (a + b <= c) or (a + c <= b) or (b + c <= a) then
    raise ETriangleError.Create('Invalid triangle: the sum of any two sides must be greater than the third side.')
  else
  begin
    s := (a + b + c) / 2;
    Result := Sqrt(s * (s - a) * (s - b) * (s - c));
  end;
end;

var
  a, b, c: Double;
begin
  a := 3.0;
  b := 4.0;
  c := 5.0;

  try
    Writeln('Area: ', CalculateTriangleArea(a, b, c):0:1);
  except
    on E: ETriangleError do
      Writeln('Error: ', E.Message);
  end;
end.
