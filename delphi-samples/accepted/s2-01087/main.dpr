program RGBColors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TRGB = record
    R, G, B: Integer;
  end;

  TColorName = (Red, Green, Blue);

var
  Colors: set of TColorName;
  Color: TColorName;
  RGB: TRGB;
begin
  Colors := [Red, Green, Blue];
  Writeln('Color    R    G    B');
  Writeln('--------------------');
  for Color in Colors do
  begin
    case Color of
      Red:
        begin
          RGB.R := 255;
          RGB.G := 0;
          RGB.B := 0;
        end;
      Green:
        begin
          RGB.R := 0;
          RGB.G := 255;
          RGB.B := 0;
        end;
      Blue:
        begin
          RGB.R := 0;
          RGB.G := 0;
          RGB.B := 255;
        end;
    end;
    Writeln(Format('%s %3d %3d %3d', [
      GetEnumName(TypeInfo(TColorName), Ord(Color)),
      RGB.R, RGB.G, RGB.B]));
  end;
end.
