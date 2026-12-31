program RectangleArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
  end;

  TRectangle = record
    Width, Height: Integer;
    function CalculateArea: Integer;
  end;

function TRectangle.CalculateArea: Integer;
begin
  Result := Width * Height;
end;

var
  Points: TList<TPoint>;
  P: TPoint;
  Rect: TRectangle;
begin
  Points := TList<TPoint>.Create;
  try
    P.X := 1; P.Y := 2; Points.Add(P);
    P.X := 3; P.Y := 4; Points.Add(P);
    P.X := 5; P.Y := 6; Points.Add(P);

    Rect.Width := 10;
    Rect.Height := 5;

    WriteLn('Rectangle area: ', Rect.CalculateArea);

    for P in Points do
      WriteLn('Point(', P.X, ', ', P.Y, ')');
  finally
    Points.Free;
  end;
end.
