program RectangleAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TRectangle = record
    Left, Top, Right, Bottom: Integer;
    function Area: Integer;
  end;

function TRectangle.Area: Integer;
begin
  Result := (Right - Left) * (Bottom - Top);
end;

function TotalArea(Rectangles: TList<TRectangle>): Integer;
var
  R: TRectangle;
begin
  Result := 0;
  for R in Rectangles do
    Result := Result + R.Area;
end;

var
  Rectangles: TList<TRectangle>;
  R: TRectangle;
begin
  Rectangles := TList<TRectangle>.Create;
  try
    R.Left := 0; R.Top := 0; R.Right := 10; R.Bottom := 10; Rectangles.Add(R);
    R.Left := 20; R.Top := 20; R.Right := 30; R.Bottom := 30; Rectangles.Add(R);
    R.Left := 40; R.Top := 40; R.Right := 50; R.Bottom := 50; Rectangles.Add(R);

    for R in Rectangles do
      Writeln('Area: ', R.Area);
    Writeln('Total area: ', TotalArea(Rectangles));
  finally
    Rectangles.Free;
  end;
end.
