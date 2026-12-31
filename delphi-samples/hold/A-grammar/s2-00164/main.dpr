program RectangleAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Point = record
    X, Y: Integer;
  end;

  Rectangle = class
  private
    FTopLeft, FBottomRight: Point;
  public
    property TopLeft: Point read FTopLeft write FTopLeft;
    property BottomRight: Point read FBottomRight write FBottomRight;
    function Area: Integer;
  end;

{ Rectangle }

function Rectangle.Area: Integer;
begin
  Result := (FBottomRight.X - FTopLeft.X) * (FBottomRight.Y - FTopLeft.Y);
end;

var
  Rectangles: TList<Rectangle>;
  TempRect: Rectangle;
  i: Integer;
begin
  Rectangles := TList<Rectangle>.Create;
  try
    TempRect := Rectangle.Create;
    TempRect.TopLeft.X := 0; TempRect.TopLeft.Y := 0;
    TempRect.BottomRight.X := 10; TempRect.BottomRight.Y := 5;
    Rectangles[0] := TempRect;

    TempRect := Rectangle.Create;
    TempRect.TopLeft.X := 2; TempRect.TopLeft.Y := 2;
    TempRect.BottomRight.X := 8; TempRect.BottomRight.Y := 7;
    Rectangles[1] := TempRect;

    Rectangles.Sort(TComparer<Rectangle>.Construct(
      function(const A, B: Rectangle): Integer
      begin
        Result := A.Area - B.Area;
      end
    ));

    for i := 0 to Rectangles.Count - 1 do
      Writeln(Rectangles[i].Area);
  finally
    Rectangles.Free;
  end;
end.
