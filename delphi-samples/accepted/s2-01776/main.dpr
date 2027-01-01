program FindPixel;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TColor = (red, green, blue);

  TPixel = record
    Color: TColor;
    Brightness: Integer;
  end;

  TUtils = class
    class function FindIndex<T>(List: TList<T>; Value: TColor): Integer;
  end;

{ TUtils }

class function TUtils.FindIndex<T>(List: TList<T>; Value: TColor): Integer;
var
  Pixel: TPixel;
begin
  Result := -1;
  for var i := 0 to List.Count - 1 do
  begin
    Pixel := List[i];
    if Pixel.Color = Value then
    begin
      Result := i;
      Break;
    end;
  end;
end;

var
  Pixels: TList<TPixel>;
  Pixel: TPixel;
  Index: Integer;
begin
  Pixels := TList<TPixel>.Create;
  try
    // Fill the list with some pixels
    Pixel.Color := red; Pixel.Brightness := 100; Pixels.Add(Pixel);
    Pixel.Color := green; Pixel.Brightness := 150; Pixels.Add(Pixel);
    Pixel.Color := blue; Pixel.Brightness := 200; Pixels.Add(Pixel);

    // Find the index of a red pixel
    Index := TUtils.FindIndex<TPixel>(Pixels, red);
    WriteLn('Index of red pixel: ', Index);
  finally
    Pixels.Free;
  end;
end.
