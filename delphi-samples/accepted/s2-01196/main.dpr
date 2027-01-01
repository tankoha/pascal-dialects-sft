program ColorConverter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TColor = record
    R, G, B: Byte;
  end;

  TColorPalette = class
  public
    function ToHex(Color: TColor): string;
  end;

{ TColorPalette }

function TColorPalette.ToHex(Color: TColor): string;
var
  FormatHex: function(Byte: Byte): string;
begin
  FormatHex := function(Byte: Byte): string
  begin
    Result := IntToHex(Byte, 2);
  end;

  Result := FormatHex(Color.R) + FormatHex(Color.G) + FormatHex(Color.B);
end;

var
  Palette: TColorPalette;
  C: TColor;
begin
  Palette := TColorPalette.Create;
  try
    C.R := 255; C.G := 128; C.B := 64;
    Writeln(Palette.ToHex(C));
  finally
    Palette.Free;
  end;
end.
