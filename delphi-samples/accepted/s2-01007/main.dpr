program RectangleAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRectangle<T> = record
    X, Y: T;
    Width, Height: T;
  end;

var
  IntRect: TRectangle<Integer>;
  FloatRect: TRectangle<Single>;
begin
  IntRect.X := 10;
  IntRect.Y := 20;
  IntRect.Width := 5;
  IntRect.Height := 3;
  Writeln(IntRect.Width * IntRect.Height);

  FloatRect.X := 1.5;
  FloatRect.Y := 2.5;
  FloatRect.Width := 2.0;
  FloatRect.Height := 1.5;
  Writeln(FloatRect.Width * FloatRect.Height:0:1);
end.
