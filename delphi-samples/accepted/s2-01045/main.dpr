program RectangleAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Rectangle = class
  private
    FWidth: Integer;
    FHeight: Integer;
  public
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
    function CalculateArea: Integer;
  end;

function Rectangle.CalculateArea: Integer;
begin
  Result := Width * Height;
end;

var
  Rectangles: TList<Rectangle>;
  R: Rectangle;
begin
  Rectangles := TList<Rectangle>.Create;
  try
    R := Rectangle.Create;
    R.Width := 3;
    R.Height := 4;
    Rectangles.Add(R);

    R := Rectangle.Create;
    R.Width := 5;
    R.Height := 5;
    Rectangles.Add(R);

    R := Rectangle.Create;
    R.Width := 7;
    R.Height := 2;
    Rectangles.Add(R);

    for R in Rectangles do
    begin
      Writeln('Rectangle ', R.Width, ' x ', R.Height, ': ', R.CalculateArea);
      R.Free;
    end;
  finally
    Rectangles.Free;
  end;
end.
